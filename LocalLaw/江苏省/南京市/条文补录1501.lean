import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《南京历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db841c818642f
原文节选
第三十八条（节选）　鼓励和支持高等院校研究团队和社会力量参与南京历史文化名城保护和传承工作。
鼓励与支持事项
-/
def check_9c6f3c48c5e0_38 : Rule := ⟨.both, "", none, "高等院校研究团队和社会力量参与南京历史文化名城保护和传承工作"⟩
theorem rule_9c6f3c48c5e0_38 (e : Evidence) (c : Claim) :
    review check_9c6f3c48c5e0_38 e c = .matchesText ↔ applies check_9c6f3c48c5e0_38 e c :=
  matches_iff check_9c6f3c48c5e0_38 e c
example : tests check_9c6f3c48c5e0_38 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《南京市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d5ba4fb6f37
原文节选
第四条（节选）　鼓励采用新技术提高物业管理和服务水平。
鼓励事项
-/
def check_0d36b2fd5de1_4 : Rule := ⟨.encourage, "", none, "采用新技术提高物业管理和服务水平"⟩
theorem rule_0d36b2fd5de1_4 (e : Evidence) (c : Claim) :
    review check_0d36b2fd5de1_4 e c = .matchesText ↔ applies check_0d36b2fd5de1_4 e c :=
  matches_iff check_0d36b2fd5de1_4 e c
example : tests check_0d36b2fd5de1_4 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《南京市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d5ba4fb6f37
原文节选
第六条（节选）　鼓励和支持物业服务企业加入物业行业协会。
鼓励与支持事项
-/
def check_0d36b2fd5de1_6 : Rule := ⟨.both, "", none, "物业服务企业加入物业行业协会"⟩
theorem rule_0d36b2fd5de1_6 (e : Evidence) (c : Claim) :
    review check_0d36b2fd5de1_6 e c = .matchesText ↔ applies check_0d36b2fd5de1_6 e c :=
  matches_iff check_0d36b2fd5de1_6 e c
example : tests check_0d36b2fd5de1_6 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《南京市促进中医药传承创新发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6eed33d80e57
原文节选
第八条（节选）　鼓励和支持社会力量通过捐赠、资助、投资等方式促进中医药传承创新发展。
鼓励与支持事项
-/
def check_afaf7c9fd468_8 : Rule := ⟨.both, "", none, "社会力量通过捐赠、资助、投资等方式促进中医药传承创新发展"⟩
theorem rule_afaf7c9fd468_8 (e : Evidence) (c : Claim) :
    review check_afaf7c9fd468_8 e c = .matchesText ↔ applies check_afaf7c9fd468_8 e c :=
  matches_iff check_afaf7c9fd468_8 e c
example : tests check_afaf7c9fd468_8 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《南京市促进中医药传承创新发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6eed33d80e57
原文节选
第二十九条（节选）　支持研发中医预防、检测、诊断、保健、康复系列设备和中药生产、流通、使用等环节的智能设备；
支持事项
-/
def check_afaf7c9fd468_29 : Rule := ⟨.support, "", none, "研发中医预防、检测、诊断、保健、康复系列设备和中药生产、流通、使用等环节的智能设备"⟩
theorem rule_afaf7c9fd468_29 (e : Evidence) (c : Claim) :
    review check_afaf7c9fd468_29 e c = .matchesText ↔ applies check_afaf7c9fd468_29 e c :=
  matches_iff check_afaf7c9fd468_29 e c
example : tests check_afaf7c9fd468_29 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《南京市促进技术转移条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d75f443db
原文节选
第二十条（节选）　鼓励建立专业性、行业性的技术转移服务机构。
鼓励事项
-/
def check_69fd8b4c0f87_20 : Rule := ⟨.encourage, "", none, "建立专业性、行业性的技术转移服务机构"⟩
theorem rule_69fd8b4c0f87_20 (e : Evidence) (c : Claim) :
    review check_69fd8b4c0f87_20 e c = .matchesText ↔ applies check_69fd8b4c0f87_20 e c :=
  matches_iff check_69fd8b4c0f87_20 e c
example : tests check_69fd8b4c0f87_20 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《南京市促进技术转移条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d75f443db
原文节选
第二十一条（节选）　支持技术转移服务机构对企业产权转让、并购、技术成果入股以及专利的有效性评估等提供相关服务。
支持事项
-/
def check_69fd8b4c0f87_21 : Rule := ⟨.support, "", none, "技术转移服务机构对企业产权转让、并购、技术成果入股以及专利的有效性评估等提供相关服务"⟩
theorem rule_69fd8b4c0f87_21 (e : Evidence) (c : Claim) :
    review check_69fd8b4c0f87_21 e c = .matchesText ↔ applies check_69fd8b4c0f87_21 e c :=
  matches_iff check_69fd8b4c0f87_21 e c
example : tests check_69fd8b4c0f87_21 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《南京市促进技术转移条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d75f443db
原文节选
第二十九条（节选）　鼓励高等院校、科研机构的科技人员携带技术成果创办或者加盟科技型企业。
鼓励事项
-/
def check_69fd8b4c0f87_29 : Rule := ⟨.encourage, "", none, "高等院校、科研机构的科技人员携带技术成果创办或者加盟科技型企业"⟩
theorem rule_69fd8b4c0f87_29 (e : Evidence) (c : Claim) :
    review check_69fd8b4c0f87_29 e c = .matchesText ↔ applies check_69fd8b4c0f87_29 e c :=
  matches_iff check_69fd8b4c0f87_29 e c
example : tests check_69fd8b4c0f87_29 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《南京市公共客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3c5b204a9
原文节选
第七条（节选）　鼓励公共客运经营者配置一定数量的无障碍车辆。
鼓励事项
-/
def check_ea838167428b_7 : Rule := ⟨.encourage, "", none, "公共客运经营者配置一定数量的无障碍车辆"⟩
theorem rule_ea838167428b_7 (e : Evidence) (c : Claim) :
    review check_ea838167428b_7 e c = .matchesText ↔ applies check_ea838167428b_7 e c :=
  matches_iff check_ea838167428b_7 e c
example : tests check_ea838167428b_7 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《南京市公共客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3c5b204a9
原文节选
第十一条（节选）　鼓励和支持城市公共汽车向新城区、开发区、镇、村和旅游景点延伸。
鼓励与支持事项
-/
def check_ea838167428b_11 : Rule := ⟨.both, "", none, "城市公共汽车向新城区、开发区、镇、村和旅游景点延伸"⟩
theorem rule_ea838167428b_11 (e : Evidence) (c : Claim) :
    review check_ea838167428b_11 e c = .matchesText ↔ applies check_ea838167428b_11 e c :=
  matches_iff check_ea838167428b_11 e c
example : tests check_ea838167428b_11 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《南京市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c85a6495499
原文节选
第二十九条（节选）　鼓励支持社会组织、企业和个人以独资、合资、合作等方式兴办养老机构。
鼓励与支持事项
-/
def check_bec7f38206cb_29 : Rule := ⟨.both, "", none, "社会组织、企业和个人以独资、合资、合作等方式兴办养老机构"⟩
theorem rule_bec7f38206cb_29 (e : Evidence) (c : Claim) :
    review check_bec7f38206cb_29 e c = .matchesText ↔ applies check_bec7f38206cb_29 e c :=
  matches_iff check_bec7f38206cb_29 e c
example : tests check_bec7f38206cb_29 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《南京市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c85a6495499
原文节选
第四十六条（节选）　鼓励保险资金投资养老服务领域。
鼓励事项
-/
def check_bec7f38206cb_46 : Rule := ⟨.encourage, "", none, "保险资金投资养老服务领域"⟩
theorem rule_bec7f38206cb_46 (e : Evidence) (c : Claim) :
    review check_bec7f38206cb_46 e c = .matchesText ↔ applies check_bec7f38206cb_46 e c :=
  matches_iff check_bec7f38206cb_46 e c
example : tests check_bec7f38206cb_46 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《南京市南朝陵墓石刻保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b72195d92540f
原文节选
第十八条（节选）　鼓励学校组织学生到南朝陵墓石刻开展学习实践活动。
鼓励事项
-/
def check_d871679cdd1c_18 : Rule := ⟨.encourage, "", none, "学校组织学生到南朝陵墓石刻开展学习实践活动"⟩
theorem rule_d871679cdd1c_18 (e : Evidence) (c : Claim) :
    review check_d871679cdd1c_18 e c = .matchesText ↔ applies check_d871679cdd1c_18 e c :=
  matches_iff check_d871679cdd1c_18 e c
example : tests check_d871679cdd1c_18 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《南京市南朝陵墓石刻保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b72195d92540f
原文节选
第二十条（节选）　鼓励和支持单位、个人依法开展与南朝陵墓石刻相关的文艺作品创作。
鼓励与支持事项
-/
def check_d871679cdd1c_20 : Rule := ⟨.both, "", none, "单位、个人依法开展与南朝陵墓石刻相关的文艺作品创作"⟩
theorem rule_d871679cdd1c_20 (e : Evidence) (c : Claim) :
    review check_d871679cdd1c_20 e c = .matchesText ↔ applies check_d871679cdd1c_20 e c :=
  matches_iff check_d871679cdd1c_20 e c
example : tests check_d871679cdd1c_20 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《南京市固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a24ff766d20df
原文节选
第八条（节选）　鼓励社会团体、志愿者依法参与固体废物污染环境防治宣传等公益活动。
鼓励事项
-/
def check_121b064c85d5_8 : Rule := ⟨.encourage, "", none, "社会团体、志愿者依法参与固体废物污染环境防治宣传等公益活动"⟩
theorem rule_121b064c85d5_8 (e : Evidence) (c : Claim) :
    review check_121b064c85d5_8 e c = .matchesText ↔ applies check_121b064c85d5_8 e c :=
  matches_iff check_121b064c85d5_8 e c
example : tests check_121b064c85d5_8 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《南京市固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a24ff766d20df
原文节选
第三十六条（节选）　鼓励汽车生产企业、电池生产企业、废旧机动车回收拆解企业与综合利用企业共建、共用废旧动力电池回收服务渠道。
鼓励事项
-/
def check_121b064c85d5_36 : Rule := ⟨.encourage, "", none, "汽车生产企业、电池生产企业、废旧机动车回收拆解企业与综合利用企业共建、共用废旧动力电池回收服务渠道"⟩
theorem rule_121b064c85d5_36 (e : Evidence) (c : Claim) :
    review check_121b064c85d5_36 e c = .matchesText ↔ applies check_121b064c85d5_36 e c :=
  matches_iff check_121b064c85d5_36 e c
example : tests check_121b064c85d5_36 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《南京市城市数字治理若干规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019540ec4ffc0475
原文节选
第十六条（节选）　鼓励和支持未来网络等数字技术的首创首用、集成应用、示范推广。
鼓励与支持事项
-/
def check_b209d5eb9e30_16 : Rule := ⟨.both, "", none, "未来网络等数字技术的首创首用、集成应用、示范推广"⟩
theorem rule_b209d5eb9e30_16 (e : Evidence) (c : Claim) :
    review check_b209d5eb9e30_16 e c = .matchesText ↔ applies check_b209d5eb9e30_16 e c :=
  matches_iff check_b209d5eb9e30_16 e c
example : tests check_b209d5eb9e30_16 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《南京市城市治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3d42d04b9
原文节选
第四十五条（节选）　鼓励有条件的机关、企业、事业单位的配建停车设施非工作时间向社会公众提供经营性停车服务。
鼓励事项
-/
def check_d8a6dd6de064_45 : Rule := ⟨.encourage, "", some "有条件的", "机关、企业、事业单位的配建停车设施非工作时间向社会公众提供经营性停车服务"⟩
theorem rule_d8a6dd6de064_45 (e : Evidence) (c : Claim) :
    review check_d8a6dd6de064_45 e c = .matchesText ↔ applies check_d8a6dd6de064_45 e c :=
  matches_iff check_d8a6dd6de064_45 e c
example : tests check_d8a6dd6de064_45 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《南京市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0803b50c419e6
原文节选
第二十八条（节选）　鼓励生产、使用不含挥发性有机物或者低挥发性有机物含量的原料和产品。
鼓励事项
-/
def check_7be9f2a3a457_28 : Rule := ⟨.encourage, "", none, "生产、使用不含挥发性有机物或者低挥发性有机物含量的原料和产品"⟩
theorem rule_7be9f2a3a457_28 (e : Evidence) (c : Claim) :
    review check_7be9f2a3a457_28 e c = .matchesText ↔ applies check_7be9f2a3a457_28 e c :=
  matches_iff check_7be9f2a3a457_28 e c
example : tests check_7be9f2a3a457_28 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《南京市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941699661159d1
原文节选
第三十四条（节选）　鼓励有条件的幼儿园延伸托育服务。
鼓励事项
-/
def check_b4f23f7b5c93_34 : Rule := ⟨.encourage, "", some "有条件的", "幼儿园延伸托育服务"⟩
theorem rule_b4f23f7b5c93_34 (e : Evidence) (c : Claim) :
    review check_b4f23f7b5c93_34 e c = .matchesText ↔ applies check_b4f23f7b5c93_34 e c :=
  matches_iff check_b4f23f7b5c93_34 e c
example : tests check_b4f23f7b5c93_34 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《南京市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941699661159d1
原文节选
第四十条（节选）　鼓励社会团体、企业事业单位为生活困难妇女的生育提供帮助。
鼓励事项
-/
def check_b4f23f7b5c93_40 : Rule := ⟨.encourage, "", none, "社会团体、企业事业单位为生活困难妇女的生育提供帮助"⟩
theorem rule_b4f23f7b5c93_40 (e : Evidence) (c : Claim) :
    review check_b4f23f7b5c93_40 e c = .matchesText ↔ applies check_b4f23f7b5c93_40 e c :=
  matches_iff check_b4f23f7b5c93_40 e c
example : tests check_b4f23f7b5c93_40 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《南京市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018929165ced45c4
原文节选
第二十四条（节选）　鼓励中小微企业购买、运用安全生产管理和技术服务。
鼓励事项
-/
def check_6ccc1caf355f_24 : Rule := ⟨.encourage, "", none, "中小微企业购买、运用安全生产管理和技术服务"⟩
theorem rule_6ccc1caf355f_24 (e : Evidence) (c : Claim) :
    review check_6ccc1caf355f_24 e c = .matchesText ↔ applies check_6ccc1caf355f_24 e c :=
  matches_iff check_6ccc1caf355f_24 e c
example : tests check_6ccc1caf355f_24 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《南京市家政服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db84b59d364cb
原文节选
第二十七条（节选）　鼓励引导更多高校人才进入家政服务领域就业创业。
鼓励事项
-/
def check_592ed8f3fb06_27 : Rule := ⟨.encourage, "", none, "引导更多高校人才进入家政服务领域就业创业"⟩
theorem rule_592ed8f3fb06_27 (e : Evidence) (c : Claim) :
    review check_592ed8f3fb06_27 e c = .matchesText ↔ applies check_592ed8f3fb06_27 e c :=
  matches_iff check_592ed8f3fb06_27 e c
example : tests check_592ed8f3fb06_27 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《南京市律师社会责任与执业保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b2fc16647365
原文节选
第十二条（节选）　鼓励律师为灵活就业和新就业形态劳动者权益保障提供公益性、专业性、综合性法律服务。
鼓励事项
-/
def check_b837f99564d0_12 : Rule := ⟨.encourage, "", none, "律师为灵活就业和新就业形态劳动者权益保障提供公益性、专业性、综合性法律服务"⟩
theorem rule_b837f99564d0_12 (e : Evidence) (c : Claim) :
    review check_b837f99564d0_12 e c = .matchesText ↔ applies check_b837f99564d0_12 e c :=
  matches_iff check_b837f99564d0_12 e c
example : tests check_b837f99564d0_12 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《南京市律师社会责任与执业保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b2fc16647365
原文节选
第十五条（节选）　鼓励律师参与进监帮教、社区矫正、反诈宣传、社区服务等公益活动。
鼓励事项
-/
def check_b837f99564d0_15 : Rule := ⟨.encourage, "", none, "律师参与进监帮教、社区矫正、反诈宣传、社区服务等公益活动"⟩
theorem rule_b837f99564d0_15 (e : Evidence) (c : Claim) :
    review check_b837f99564d0_15 e c = .matchesText ↔ applies check_b837f99564d0_15 e c :=
  matches_iff check_b837f99564d0_15 e c
example : tests check_b837f99564d0_15 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《南京市技术市场促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612826e6e6698c
原文节选
第十四条（节选）　鼓励技术交易服务机构开展技术交易信息的采集、加工、评价和发布活动。
鼓励事项
-/
def check_6746d94ace10_14 : Rule := ⟨.encourage, "", none, "技术交易服务机构开展技术交易信息的采集、加工、评价和发布活动"⟩
theorem rule_6746d94ace10_14 (e : Evidence) (c : Claim) :
    review check_6746d94ace10_14 e c = .matchesText ↔ applies check_6746d94ace10_14 e c :=
  matches_iff check_6746d94ace10_14 e c
example : tests check_6746d94ace10_14 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《南京市技术市场促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612826e6e6698c
原文节选
第十八条（节选）　鼓励技术交易服务机构按照自愿、平等的原则依法成立行业协会。
鼓励事项
-/
def check_6746d94ace10_18 : Rule := ⟨.encourage, "", none, "技术交易服务机构按照自愿、平等的原则依法成立行业协会"⟩
theorem rule_6746d94ace10_18 (e : Evidence) (c : Claim) :
    review check_6746d94ace10_18 e c = .matchesText ↔ applies check_6746d94ace10_18 e c :=
  matches_iff check_6746d94ace10_18 e c
example : tests check_6746d94ace10_18 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《南京市教育督导条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016bb718ffca2d22
原文节选
第八条（节选）　鼓励和支持学生及其家长、教师、相关专业人员、专业机构和社会公众有序参与教育督导工作。
鼓励与支持事项
-/
def check_b2eec7f81bf0_8 : Rule := ⟨.both, "", none, "学生及其家长、教师、相关专业人员、专业机构和社会公众有序参与教育督导工作"⟩
theorem rule_b2eec7f81bf0_8 (e : Evidence) (c : Claim) :
    review check_b2eec7f81bf0_8 e c = .matchesText ↔ applies check_b2eec7f81bf0_8 e c :=
  matches_iff check_b2eec7f81bf0_8 e c
example : tests check_b2eec7f81bf0_8 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《南京市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08a160174a0b5719b002c
原文节选
第三十五条（节选）　鼓励公民自愿对处于困难的人以适当方式提供帮助。
鼓励事项
-/
def check_df0d94c62513_35 : Rule := ⟨.encourage, "", none, "公民自愿对处于困难的人以适当方式提供帮助"⟩
theorem rule_df0d94c62513_35 (e : Evidence) (c : Claim) :
    review check_df0d94c62513_35 e c = .matchesText ↔ applies check_df0d94c62513_35 e c :=
  matches_iff check_df0d94c62513_35 e c
example : tests check_df0d94c62513_35 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《南京市旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b3f286e38
原文节选
第四十条（节选）　鼓励和支持农村集体经济组织、农民专业合作社和其他投资主体利用自有资源、乡村特色资源依法从事乡村旅游经营活动。
鼓励与支持事项
-/
def check_f4392cc579cb_40 : Rule := ⟨.both, "", none, "农村集体经济组织、农民专业合作社和其他投资主体利用自有资源、乡村特色资源依法从事乡村旅游经营活动"⟩
theorem rule_f4392cc579cb_40 (e : Evidence) (c : Claim) :
    review check_f4392cc579cb_40 e c = .matchesText ↔ applies check_f4392cc579cb_40 e c :=
  matches_iff check_f4392cc579cb_40 e c
example : tests check_f4392cc579cb_40 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《南京市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018584e1815412f8
原文节选
第二十条（节选）　鼓励、支持特殊教育学校开设学前班（部）。
鼓励与支持事项
-/
def check_b6dd69a2af10_20 : Rule := ⟨.both, "", none, "特殊教育学校开设学前班（部）"⟩
theorem rule_b6dd69a2af10_20 (e : Evidence) (c : Claim) :
    review check_b6dd69a2af10_20 e c = .matchesText ↔ applies check_b6dd69a2af10_20 e c :=
  matches_iff check_b6dd69a2af10_20 e c
example : tests check_b6dd69a2af10_20 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《南京市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018584e1815412f8
原文节选
第二十九条（节选）　鼓励农村残疾人从事种养业、手工业和多种经营。
鼓励事项
-/
def check_b6dd69a2af10_29 : Rule := ⟨.encourage, "", none, "农村残疾人从事种养业、手工业和多种经营"⟩
theorem rule_b6dd69a2af10_29 (e : Evidence) (c : Claim) :
    review check_b6dd69a2af10_29 e c = .matchesText ↔ applies check_b6dd69a2af10_29 e c :=
  matches_iff check_b6dd69a2af10_29 e c
example : tests check_b6dd69a2af10_29 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《南京市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018584e1815412f8
原文节选
第三十条（节选）　鼓励、支持社会培训机构举办有助于残疾人就业的职业技能培训项目。
鼓励与支持事项
-/
def check_b6dd69a2af10_30 : Rule := ⟨.both, "", none, "社会培训机构举办有助于残疾人就业的职业技能培训项目"⟩
theorem rule_b6dd69a2af10_30 (e : Evidence) (c : Claim) :
    review check_b6dd69a2af10_30 e c = .matchesText ↔ applies check_b6dd69a2af10_30 e c :=
  matches_iff check_b6dd69a2af10_30 e c
example : tests check_b6dd69a2af10_30 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《南京市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018584e1815412f8
原文节选
第三十九条（节选）　鼓励残疾人参加意外伤害以及补充养老、医疗、重大疾病等商业保险。
鼓励事项
-/
def check_b6dd69a2af10_39 : Rule := ⟨.encourage, "", none, "残疾人参加意外伤害以及补充养老、医疗、重大疾病等商业保险"⟩
theorem rule_b6dd69a2af10_39 (e : Evidence) (c : Claim) :
    review check_b6dd69a2af10_39 e c = .matchesText ↔ applies check_b6dd69a2af10_39 e c :=
  matches_iff check_b6dd69a2af10_39 e c
example : tests check_b6dd69a2af10_39 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《南京市民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec033719f71a7
原文节选
第十五条（节选）　鼓励中介服务机构为用能单位提供民用建筑节能诊断、设计、融资、改造、运行等合同能源管理服务。
鼓励事项
-/
def check_4ac63fd6c002_15 : Rule := ⟨.encourage, "", none, "中介服务机构为用能单位提供民用建筑节能诊断、设计、融资、改造、运行等合同能源管理服务"⟩
theorem rule_4ac63fd6c002_15 (e : Evidence) (c : Claim) :
    review check_4ac63fd6c002_15 e c = .matchesText ↔ applies check_4ac63fd6c002_15 e c :=
  matches_iff check_4ac63fd6c002_15 e c
example : tests check_4ac63fd6c002_15 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《南京市消防条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf29019541042f6d1cdc
原文节选
第二十二条（节选）　鼓励、支持有条件的住宅小区和其他单位建设微型消防站。
鼓励与支持事项
-/
def check_46663b52e1c9_22 : Rule := ⟨.both, "", some "有条件的", "住宅小区和其他单位建设微型消防站"⟩
theorem rule_46663b52e1c9_22 (e : Evidence) (c : Claim) :
    review check_46663b52e1c9_22 e c = .matchesText ↔ applies check_46663b52e1c9_22 e c :=
  matches_iff check_46663b52e1c9_22 e c
example : tests check_46663b52e1c9_22 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《南京市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b7224304648e6
原文节选
第三十三条（节选）　鼓励湿地生态保护地区与湿地生态受益地区人民政府或者江北新区管理机构通过协商或者市场机制进行地区间湿地生态保护补偿。
鼓励事项
-/
def check_917950f65257_33 : Rule := ⟨.encourage, "", none, "湿地生态保护地区与湿地生态受益地区人民政府或者江北新区管理机构通过协商或者市场机制进行地区间湿地生态保护补偿"⟩
theorem rule_917950f65257_33 (e : Evidence) (c : Claim) :
    review check_917950f65257_33 e c = .matchesText ↔ applies check_917950f65257_33 e c :=
  matches_iff check_917950f65257_33 e c
example : tests check_917950f65257_33 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《南京市献血条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f16da78a04d7
原文节选
第三条（节选）　鼓励十八周岁至五十五周岁的健康公民自愿献血；
鼓励事项
-/
def check_64ce80d6b047_3 : Rule := ⟨.encourage, "", none, "十八周岁至五十五周岁的健康公民自愿献血"⟩
theorem rule_64ce80d6b047_3 (e : Evidence) (c : Claim) :
    review check_64ce80d6b047_3 e c = .matchesText ↔ applies check_64ce80d6b047_3 e c :=
  matches_iff check_64ce80d6b047_3 e c
example : tests check_64ce80d6b047_3 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《南京市献血条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f16da78a04d7
原文节选
第七条（节选）　鼓励公民、法人或者其他组织依法开展献血志愿服务。
鼓励事项
-/
def check_64ce80d6b047_7 : Rule := ⟨.encourage, "", none, "公民、法人或者其他组织依法开展献血志愿服务"⟩
theorem rule_64ce80d6b047_7 (e : Evidence) (c : Claim) :
    review check_64ce80d6b047_7 e c = .matchesText ↔ applies check_64ce80d6b047_7 e c :=
  matches_iff check_64ce80d6b047_7 e c
example : tests check_64ce80d6b047_7 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《南京市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08f0e0174a0b3aa23007d
原文节选
第九条（节选）　支持生活垃圾源头减量、分类投放、资源化利用等新技术、新工艺、新材料、新装备的研发和应用。
支持事项
-/
def check_ed9d801dc2e4_9 : Rule := ⟨.support, "", none, "生活垃圾源头减量、分类投放、资源化利用等新技术、新工艺、新材料、新装备的研发和应用"⟩
theorem rule_ed9d801dc2e4_9 (e : Evidence) (c : Claim) :
    review check_ed9d801dc2e4_9 e c = .matchesText ↔ applies check_ed9d801dc2e4_9 e c :=
  matches_iff check_ed9d801dc2e4_9 e c
example : tests check_ed9d801dc2e4_9 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《南京市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc5d46020369c
原文节选
第五十六条（节选）　鼓励电梯使用单位、维护保养单位和检验、检测机构单独或者共同投保电梯安全责任保险。
鼓励事项
-/
def check_f55a0c3ff2b0_56 : Rule := ⟨.encourage, "", none, "电梯使用单位、维护保养单位和检验、检测机构单独或者共同投保电梯安全责任保险"⟩
theorem rule_f55a0c3ff2b0_56 (e : Evidence) (c : Claim) :
    review check_f55a0c3ff2b0_56 e c = .matchesText ↔ applies check_f55a0c3ff2b0_56 e c :=
  matches_iff check_f55a0c3ff2b0_56 e c
example : tests check_f55a0c3ff2b0_56 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《南京市知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f38646956767
原文节选
第二十一条（节选）　鼓励有条件的企业通过知识产权交叉许可等方式开展国际知识产权合作。
鼓励事项
-/
def check_719bc0378481_21 : Rule := ⟨.encourage, "", some "有条件的", "企业通过知识产权交叉许可等方式开展国际知识产权合作"⟩
theorem rule_719bc0378481_21 (e : Evidence) (c : Claim) :
    review check_719bc0378481_21 e c = .matchesText ↔ applies check_719bc0378481_21 e c :=
  matches_iff check_719bc0378481_21 e c
example : tests check_719bc0378481_21 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《南京市知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f38646956767
原文节选
第四十二条（节选）　支持知识产权公共服务机构提供海外知识产权风险防控与纠纷应对指导服务；
支持事项
-/
def check_719bc0378481_42 : Rule := ⟨.support, "", none, "知识产权公共服务机构提供海外知识产权风险防控与纠纷应对指导服务"⟩
theorem rule_719bc0378481_42 (e : Evidence) (c : Claim) :
    review check_719bc0378481_42 e c = .matchesText ↔ applies check_719bc0378481_42 e c :=
  matches_iff check_719bc0378481_42 e c
example : tests check_719bc0378481_42 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《南京市知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f38646956767
原文节选
第四十四条（节选）　鼓励和支持企业、高等学校、科研机构、行业组织等将具有自主知识产权的创新成果转化为标准。
鼓励与支持事项
-/
def check_719bc0378481_44 : Rule := ⟨.both, "", none, "企业、高等学校、科研机构、行业组织等将具有自主知识产权的创新成果转化为标准"⟩
theorem rule_719bc0378481_44 (e : Evidence) (c : Claim) :
    review check_719bc0378481_44 e c = .matchesText ↔ applies check_719bc0378481_44 e c :=
  matches_iff check_719bc0378481_44 e c
example : tests check_719bc0378481_44 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《南京市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c7b4eaf5424
原文节选
第二十八条（节选）　鼓励企业事业单位等记录自身业务活动中产生的市场信用信息。
鼓励事项
-/
def check_515e0fb155dc_28 : Rule := ⟨.encourage, "", none, "企业事业单位等记录自身业务活动中产生的市场信用信息"⟩
theorem rule_515e0fb155dc_28 (e : Evidence) (c : Claim) :
    review check_515e0fb155dc_28 e c = .matchesText ↔ applies check_515e0fb155dc_28 e c :=
  matches_iff check_515e0fb155dc_28 e c
example : tests check_515e0fb155dc_28 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《南京市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c7b4eaf5424
原文节选
第三十六条（节选）　鼓励企业事业单位等在南京市民卡中为良好社会信用主体加载相关便利和优惠。
鼓励事项
-/
def check_515e0fb155dc_36 : Rule := ⟨.encourage, "", none, "企业事业单位等在南京市民卡中为良好社会信用主体加载相关便利和优惠"⟩
theorem rule_515e0fb155dc_36 (e : Evidence) (c : Claim) :
    review check_515e0fb155dc_36 e c = .matchesText ↔ applies check_515e0fb155dc_36 e c :=
  matches_iff check_515e0fb155dc_36 e c
example : tests check_515e0fb155dc_36 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《南京市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c7b4eaf5424
原文节选
第四十八条（节选）　鼓励市场主体在生产经营、交易谈判等经济活动中参考使用社会信用信息、信用评分和信用评级评价结果。
鼓励事项
-/
def check_515e0fb155dc_48 : Rule := ⟨.encourage, "", none, "市场主体在生产经营、交易谈判等经济活动中参考使用社会信用信息、信用评分和信用评级评价结果"⟩
theorem rule_515e0fb155dc_48 (e : Evidence) (c : Claim) :
    review check_515e0fb155dc_48 e c = .matchesText ↔ applies check_515e0fb155dc_48 e c :=
  matches_iff check_515e0fb155dc_48 e c
example : tests check_515e0fb155dc_48 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《南京市社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f7c8d6e02db
原文节选
第二十二条（节选）　鼓励和支持群众威信高、调解经验丰富的人民调解员成立个人调解工作室。
鼓励与支持事项
-/
def check_5567adcc145b_22 : Rule := ⟨.both, "", none, "群众威信高、调解经验丰富的人民调解员成立个人调解工作室"⟩
theorem rule_5567adcc145b_22 (e : Evidence) (c : Claim) :
    review check_5567adcc145b_22 e c = .matchesText ↔ applies check_5567adcc145b_22 e c :=
  matches_iff check_5567adcc145b_22 e c
example : tests check_5567adcc145b_22 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《南京市社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f7c8d6e02db
原文节选
第四十条（节选）　鼓励社会公众参与商业保险和参加互助保险。
鼓励事项
-/
def check_5567adcc145b_40 : Rule := ⟨.encourage, "", none, "社会公众参与商业保险和参加互助保险"⟩
theorem rule_5567adcc145b_40 (e : Evidence) (c : Claim) :
    review check_5567adcc145b_40 e c = .matchesText ↔ applies check_5567adcc145b_40 e c :=
  matches_iff check_5567adcc145b_40 e c
example : tests check_5567adcc145b_40 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《南京市社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f7c8d6e02db
原文节选
第四十二条（节选）　鼓励和支持村（居）民委员会以及易受突发事件危害的单位组建基层应急救援队伍。
鼓励与支持事项
-/
def check_5567adcc145b_42 : Rule := ⟨.both, "", none, "村（居）民委员会以及易受突发事件危害的单位组建基层应急救援队伍"⟩
theorem rule_5567adcc145b_42 (e : Evidence) (c : Claim) :
    review check_5567adcc145b_42 e c = .matchesText ↔ applies check_5567adcc145b_42 e c :=
  matches_iff check_5567adcc145b_42 e c
example : tests check_5567adcc145b_42 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《南京市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d2ce81120c
原文节选
第十六条（节选）　鼓励单位和个人利用互联网等媒体开展科普活动。
鼓励事项
-/
def check_f49981c16bb1_16 : Rule := ⟨.encourage, "", none, "单位和个人利用互联网等媒体开展科普活动"⟩
theorem rule_f49981c16bb1_16 (e : Evidence) (c : Claim) :
    review check_f49981c16bb1_16 e c = .matchesText ↔ applies check_f49981c16bb1_16 e c :=
  matches_iff check_f49981c16bb1_16 e c
example : tests check_f49981c16bb1_16 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《南京市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d2ce81120c
原文节选
第三十五条（节选）　鼓励单位和个人设立科普基金、捐赠财产和以独资、合伙、股份合作等形式兴办科普事业。
鼓励事项
-/
def check_f49981c16bb1_35 : Rule := ⟨.encourage, "", none, "单位和个人设立科普基金、捐赠财产和以独资、合伙、股份合作等形式兴办科普事业"⟩
theorem rule_f49981c16bb1_35 (e : Evidence) (c : Claim) :
    review check_f49981c16bb1_35 e c = .matchesText ↔ applies check_f49981c16bb1_35 e c :=
  matches_iff check_f49981c16bb1_35 e c
example : tests check_f49981c16bb1_35 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《南京市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc43434d21d07
原文节选
第二十一条（节选）　鼓励科技型中小企业开展技术创新活动。
鼓励事项
-/
def check_3287e27298cb_21 : Rule := ⟨.encourage, "", none, "科技型中小企业开展技术创新活动"⟩
theorem rule_3287e27298cb_21 (e : Evidence) (c : Claim) :
    review check_3287e27298cb_21 e c = .matchesText ↔ applies check_3287e27298cb_21 e c :=
  matches_iff check_3287e27298cb_21 e c
example : tests check_3287e27298cb_21 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《南京市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc43434d21d07
原文节选
第三十条（节选）　支持江苏南京国家农业高新技术产业示范区和南京国家现代农业产业科技创新中心建设。
支持事项
-/
def check_3287e27298cb_30 : Rule := ⟨.support, "", none, "江苏南京国家农业高新技术产业示范区和南京国家现代农业产业科技创新中心建设"⟩
theorem rule_3287e27298cb_30 (e : Evidence) (c : Claim) :
    review check_3287e27298cb_30 e c = .matchesText ↔ applies check_3287e27298cb_30 e c :=
  matches_iff check_3287e27298cb_30 e c
example : tests check_3287e27298cb_30 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《南京市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc43434d21d07
原文节选
第三十五条（节选）　鼓励科学技术研究开发机构、高等学校引进和聘用企业科技人才。
鼓励事项
-/
def check_3287e27298cb_35 : Rule := ⟨.encourage, "", none, "科学技术研究开发机构、高等学校引进和聘用企业科技人才"⟩
theorem rule_3287e27298cb_35 (e : Evidence) (c : Claim) :
    review check_3287e27298cb_35 e c = .matchesText ↔ applies check_3287e27298cb_35 e c :=
  matches_iff check_3287e27298cb_35 e c
example : tests check_3287e27298cb_35 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《南京市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc43434d21d07
原文节选
第四十八条（节选）　鼓励行业协会、学会等社会组织参与有关科技创新规划编制、技术标准制定、科技成果转化、科技奖励等活动。
鼓励事项
-/
def check_3287e27298cb_48 : Rule := ⟨.encourage, "", none, "行业协会、学会等社会组织参与有关科技创新规划编制、技术标准制定、科技成果转化、科技奖励等活动"⟩
theorem rule_3287e27298cb_48 (e : Evidence) (c : Claim) :
    review check_3287e27298cb_48 e c = .matchesText ↔ applies check_3287e27298cb_48 e c :=
  matches_iff check_3287e27298cb_48 e c
example : tests check_3287e27298cb_48 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《南京市红色文化资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817a333243017a37b5f57c0590
原文节选
第十一条（节选）　鼓励单位和个人将文献资料、纪念物品等红色文化资源依法捐赠或者出借给收藏研究机构。
鼓励事项
-/
def check_95c5d8b0a110_11 : Rule := ⟨.encourage, "", none, "单位和个人将文献资料、纪念物品等红色文化资源依法捐赠或者出借给收藏研究机构"⟩
theorem rule_95c5d8b0a110_11 (e : Evidence) (c : Claim) :
    review check_95c5d8b0a110_11 e c = .matchesText ↔ applies check_95c5d8b0a110_11 e c :=
  matches_iff check_95c5d8b0a110_11 e c
example : tests check_95c5d8b0a110_11 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《南京市红色文化资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817a333243017a37b5f57c0590
原文节选
第三十一条（节选）　鼓励和支持社会各界开展红色文化学术研究、交流等活动。
鼓励与支持事项
-/
def check_95c5d8b0a110_31 : Rule := ⟨.both, "", none, "社会各界开展红色文化学术研究、交流等活动"⟩
theorem rule_95c5d8b0a110_31 (e : Evidence) (c : Claim) :
    review check_95c5d8b0a110_31 e c = .matchesText ↔ applies check_95c5d8b0a110_31 e c :=
  matches_iff check_95c5d8b0a110_31 e c
example : tests check_95c5d8b0a110_31 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《南京市红色文化资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817a333243017a37b5f57c0590
原文节选
第三十二条（节选）　鼓励和支持具备开放条件的不可移动红色文化资源免费向社会公众开放。
鼓励与支持事项
-/
def check_95c5d8b0a110_32 : Rule := ⟨.both, "", none, "具备开放条件的不可移动红色文化资源免费向社会公众开放"⟩
theorem rule_95c5d8b0a110_32 (e : Evidence) (c : Claim) :
    review check_95c5d8b0a110_32 e c = .matchesText ↔ applies check_95c5d8b0a110_32 e c :=
  matches_iff check_95c5d8b0a110_32 e c
example : tests check_95c5d8b0a110_32 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《南京市红色文化资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817a333243017a37b5f57c0590
原文节选
第三十五条（节选）　鼓励和支持有关部门和单位组织新入职的国家公职人员在英雄烈士纪念设施举行宣誓仪式和纪念活动。
鼓励与支持事项
-/
def check_95c5d8b0a110_35 : Rule := ⟨.both, "", none, "有关部门和单位组织新入职的国家公职人员在英雄烈士纪念设施举行宣誓仪式和纪念活动"⟩
theorem rule_95c5d8b0a110_35 (e : Evidence) (c : Claim) :
    review check_95c5d8b0a110_35 e c = .matchesText ↔ applies check_95c5d8b0a110_35 e c :=
  matches_iff check_95c5d8b0a110_35 e c
example : tests check_95c5d8b0a110_35 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《南京市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168ac0a22b60abc
原文节选
第二十三条（节选）　鼓励电动自行车所有人、使用人投保人身意外伤害险、第三者责任险和车辆盗抢险等保险。
鼓励事项
-/
def check_e3b6f3942ad4_23 : Rule := ⟨.encourage, "", none, "电动自行车所有人、使用人投保人身意外伤害险、第三者责任险和车辆盗抢险等保险"⟩
theorem rule_e3b6f3942ad4_23 (e : Evidence) (c : Claim) :
    review check_e3b6f3942ad4_23 e c = .matchesText ↔ applies check_e3b6f3942ad4_23 e c :=
  matches_iff check_e3b6f3942ad4_23 e c
example : tests check_e3b6f3942ad4_23 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《南京市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168ac0a22b60abc
原文节选
第六十条（节选）　鼓励单位和个人为道路交通安全管理工作提供志愿服务。
鼓励事项
-/
def check_e3b6f3942ad4_60 : Rule := ⟨.encourage, "", none, "单位和个人为道路交通安全管理工作提供志愿服务"⟩
theorem rule_e3b6f3942ad4_60 (e : Evidence) (c : Claim) :
    review check_e3b6f3942ad4_60 e c = .matchesText ↔ applies check_e3b6f3942ad4_60 e c :=
  matches_iff check_e3b6f3942ad4_60 e c
example : tests check_e3b6f3942ad4_60 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《南京市雨花台烈士陵园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017efb670e3a6e30
原文节选
第二十三条（节选）　鼓励高等院校、科研机构等单位和个人参与雨花英烈事迹与精神的研究工作。
鼓励事项
-/
def check_3cadbf8f573a_23 : Rule := ⟨.encourage, "", none, "高等院校、科研机构等单位和个人参与雨花英烈事迹与精神的研究工作"⟩
theorem rule_3cadbf8f573a_23 (e : Evidence) (c : Claim) :
    review check_3cadbf8f573a_23 e c = .matchesText ↔ applies check_3cadbf8f573a_23 e c :=
  matches_iff check_3cadbf8f573a_23 e c
example : tests check_3cadbf8f573a_23 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《南京市雨花台烈士陵园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017efb670e3a6e30
原文节选
第二十八条（节选）　鼓励雨花台烈士陵园所在地的区、街道、社区与陵园管理机构共建红色城区、红色街道、红色社区。
鼓励事项
-/
def check_3cadbf8f573a_28 : Rule := ⟨.encourage, "", none, "雨花台烈士陵园所在地的区、街道、社区与陵园管理机构共建红色城区、红色街道、红色社区"⟩
theorem rule_3cadbf8f573a_28 (e : Evidence) (c : Claim) :
    review check_3cadbf8f573a_28 e c = .matchesText ↔ applies check_3cadbf8f573a_28 e c :=
  matches_iff check_3cadbf8f573a_28 e c
example : tests check_3cadbf8f573a_28 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《南京市雨花台烈士陵园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017efb670e3a6e30
原文节选
第二十九条（节选）　鼓励少先队和共青团的基层组织争创以雨花英烈英名命名的荣誉。
鼓励事项
-/
def check_3cadbf8f573a_29 : Rule := ⟨.encourage, "", none, "少先队和共青团的基层组织争创以雨花英烈英名命名的荣誉"⟩
theorem rule_3cadbf8f573a_29 (e : Evidence) (c : Claim) :
    review check_3cadbf8f573a_29 e c = .matchesText ↔ applies check_3cadbf8f573a_29 e c :=
  matches_iff check_3cadbf8f573a_29 e c
example : tests check_3cadbf8f573a_29 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
