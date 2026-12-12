import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《合肥市促进民营经济发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a66c1b46c0624
原文节选
第十四条（节选）　鼓励和支持民营经济组织申报驰名商标、省级专业商标品牌基地等。
鼓励与支持事项
-/
def check_a9054735f30c_14 : Rule := ⟨.both, "", none, "民营经济组织申报驰名商标、省级专业商标品牌基地等"⟩
theorem rule_a9054735f30c_14 (e : Evidence) (c : Claim) :
    review check_a9054735f30c_14 e c = .matchesText ↔ applies check_a9054735f30c_14 e c :=
  matches_iff check_a9054735f30c_14 e c
example : tests check_a9054735f30c_14 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《合肥市促进民营经济发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a66c1b46c0624
原文节选
第二十九条（节选）　鼓励中介机构、行业组织为民营经济组织提供创业辅导、市场开拓、筹资融资、贷款担保、产权交易、信息咨询、人才引进和法律咨询等服务。
鼓励事项
-/
def check_a9054735f30c_29 : Rule := ⟨.encourage, "", none, "中介机构、行业组织为民营经济组织提供创业辅导、市场开拓、筹资融资、贷款担保、产权交易、信息咨询、人才引进和法律咨询等服务"⟩
theorem rule_a9054735f30c_29 (e : Evidence) (c : Claim) :
    review check_a9054735f30c_29 e c = .matchesText ↔ applies check_a9054735f30c_29 e c :=
  matches_iff check_a9054735f30c_29 e c
example : tests check_a9054735f30c_29 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《合肥市全民健身场地设施条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601932d5dceca5a14
原文节选
第九条（节选）　鼓励社会力量申请利用城市公益性建设用地和城市空闲资源建设全民健身场地设施。
鼓励事项
-/
def check_f42f52b7c44c_9 : Rule := ⟨.encourage, "", none, "社会力量申请利用城市公益性建设用地和城市空闲资源建设全民健身场地设施"⟩
theorem rule_f42f52b7c44c_9 (e : Evidence) (c : Claim) :
    review check_f42f52b7c44c_9 e c = .matchesText ↔ applies check_f42f52b7c44c_9 e c :=
  matches_iff check_f42f52b7c44c_9 e c
example : tests check_f42f52b7c44c_9 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《合肥市全民健身场地设施条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601932d5dceca5a14
原文节选
第十七条（节选）　鼓励社会力量在商务办公区、产业园区、大型商业综合体、社区中心等建设室内外全民健身场地设施。
鼓励事项
-/
def check_f42f52b7c44c_17 : Rule := ⟨.encourage, "", none, "社会力量在商务办公区、产业园区、大型商业综合体、社区中心等建设室内外全民健身场地设施"⟩
theorem rule_f42f52b7c44c_17 (e : Evidence) (c : Claim) :
    review check_f42f52b7c44c_17 e c = .matchesText ↔ applies check_f42f52b7c44c_17 e c :=
  matches_iff check_f42f52b7c44c_17 e c
example : tests check_f42f52b7c44c_17 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《合肥市全民健身场地设施条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601932d5dceca5a14
原文节选
第二十条（节选）　鼓励机关、事业单位、国有企业的健身场地设施向公众开放。
鼓励事项
-/
def check_f42f52b7c44c_20 : Rule := ⟨.encourage, "", none, "机关、事业单位、国有企业的健身场地设施向公众开放"⟩
theorem rule_f42f52b7c44c_20 (e : Evidence) (c : Claim) :
    review check_f42f52b7c44c_20 e c = .matchesText ↔ applies check_f42f52b7c44c_20 e c :=
  matches_iff check_f42f52b7c44c_20 e c
example : tests check_f42f52b7c44c_20 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《合肥市公共资源交易管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96e213d25016e24d29280002b
原文节选
第十四条（节选）　鼓励未列入交易目录的公共资源交易项目进入公共资源交易中心交易。
鼓励事项
-/
def check_8d9ba4f5e1fb_14 : Rule := ⟨.encourage, "", none, "未列入交易目录的公共资源交易项目进入公共资源交易中心交易"⟩
theorem rule_8d9ba4f5e1fb_14 (e : Evidence) (c : Claim) :
    review check_8d9ba4f5e1fb_14 e c = .matchesText ↔ applies check_8d9ba4f5e1fb_14 e c :=
  matches_iff check_8d9ba4f5e1fb_14 e c
example : tests check_8d9ba4f5e1fb_14 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《合肥市公园条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddabe01831bf2add86046
原文节选
第七条（节选）　鼓励社会资本、自然人投资的园林对外开放。
鼓励事项
-/
def check_d615cb1ded8d_7 : Rule := ⟨.encourage, "", none, "社会资本、自然人投资的园林对外开放"⟩
theorem rule_d615cb1ded8d_7 (e : Evidence) (c : Claim) :
    review check_d615cb1ded8d_7 e c = .matchesText ↔ applies check_d615cb1ded8d_7 e c :=
  matches_iff check_d615cb1ded8d_7 e c
example : tests check_d615cb1ded8d_7 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《合肥市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f0e14d122632
原文节选
第十三条（节选）　支持社会资本参与古树名木和古树后备资源的修复保护。
支持事项
-/
def check_982f50e8f9d3_13 : Rule := ⟨.support, "", none, "社会资本参与古树名木和古树后备资源的修复保护"⟩
theorem rule_982f50e8f9d3_13 (e : Evidence) (c : Claim) :
    review check_982f50e8f9d3_13 e c = .matchesText ↔ applies check_982f50e8f9d3_13 e c :=
  matches_iff check_982f50e8f9d3_13 e c
example : tests check_982f50e8f9d3_13 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《合肥市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197521e9dd929e4
原文节选
第十三条（节选）　鼓励在城市供水工程建设中应用新技术、新材料、新设备、新工艺。
鼓励事项
-/
def check_26073ceee461_13 : Rule := ⟨.encourage, "", none, "在城市供水工程建设中应用新技术、新材料、新设备、新工艺"⟩
theorem rule_26073ceee461_13 (e : Evidence) (c : Claim) :
    review check_26073ceee461_13 e c = .matchesText ↔ applies check_26073ceee461_13 e c :=
  matches_iff check_26073ceee461_13 e c
example : tests check_26073ceee461_13 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《合肥市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197521e9dd929e4
原文节选
第三十八条（节选）　鼓励有条件的工业园区实行分质供水。
鼓励事项
-/
def check_26073ceee461_38 : Rule := ⟨.encourage, "", some "有条件的", "工业园区实行分质供水"⟩
theorem rule_26073ceee461_38 (e : Evidence) (c : Claim) :
    review check_26073ceee461_38 e c = .matchesText ↔ applies check_26073ceee461_38 e c :=
  matches_iff check_26073ceee461_38 e c
example : tests check_26073ceee461_38 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《合肥市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1e8c2deb07fa9
原文节选
第二十六条（节选）　鼓励滨水区域、老旧小区更新改造同步建设雨水花园、透水铺装等设施。
鼓励事项
-/
def check_efbf6f3cbffc_26 : Rule := ⟨.encourage, "", none, "滨水区域、老旧小区更新改造同步建设雨水花园、透水铺装等设施"⟩
theorem rule_efbf6f3cbffc_26 (e : Evidence) (c : Claim) :
    review check_efbf6f3cbffc_26 e c = .matchesText ↔ applies check_efbf6f3cbffc_26 e c :=
  matches_iff check_efbf6f3cbffc_26 e c
example : tests check_efbf6f3cbffc_26 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《合肥市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1e8c2deb07fa9
原文节选
第四十一条（节选）　鼓励社会资本参与城市更新。
鼓励事项
-/
def check_efbf6f3cbffc_41 : Rule := ⟨.encourage, "", none, "社会资本参与城市更新"⟩
theorem rule_efbf6f3cbffc_41 (e : Evidence) (c : Claim) :
    review check_efbf6f3cbffc_41 e c = .matchesText ↔ applies check_efbf6f3cbffc_41 e c :=
  matches_iff check_efbf6f3cbffc_41 e c
example : tests check_efbf6f3cbffc_41 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《合肥市城市集中供热管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df3701773d7cbfb15dc2
原文节选
第十七条（节选）　鼓励建设单位委托供热企业对新建建筑供热设施统一建设、统一管理和维护。
鼓励事项
-/
def check_ee7cbd50941c_17 : Rule := ⟨.encourage, "", none, "建设单位委托供热企业对新建建筑供热设施统一建设、统一管理和维护"⟩
theorem rule_ee7cbd50941c_17 (e : Evidence) (c : Claim) :
    review check_ee7cbd50941c_17 e c = .matchesText ↔ applies check_ee7cbd50941c_17 e c :=
  matches_iff check_ee7cbd50941c_17 e c
example : tests check_ee7cbd50941c_17 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《合肥市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084f95c802a38
原文节选
第四十三条（节选）　鼓励符合条件的单位和个人兴办环境卫生服务企业。
鼓励事项
-/
def check_de04d8fbddfd_43 : Rule := ⟨.encourage, "", some "符合条件的", "单位和个人兴办环境卫生服务企业"⟩
theorem rule_de04d8fbddfd_43 (e : Evidence) (c : Claim) :
    review check_de04d8fbddfd_43 e c = .matchesText ↔ applies check_de04d8fbddfd_43 e c :=
  matches_iff check_de04d8fbddfd_43 e c
example : tests check_de04d8fbddfd_43 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《合肥市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283f6f0c7eea
原文节选
第五条（节选）　鼓励企业和其他组织以及个人投资建设市政设施。
鼓励事项
-/
def check_bf2c6b460b4e_5 : Rule := ⟨.encourage, "", none, "企业和其他组织以及个人投资建设市政设施"⟩
theorem rule_bf2c6b460b4e_5 (e : Evidence) (c : Claim) :
    review check_bf2c6b460b4e_5 e c = .matchesText ↔ applies check_bf2c6b460b4e_5 e c :=
  matches_iff check_bf2c6b460b4e_5 e c
example : tests check_bf2c6b460b4e_5 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《合肥市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd81aa4f0678f
原文节选
第十六条（节选）　鼓励采取提前预约、箱体收集等方式收集运输装修垃圾。
鼓励事项
-/
def check_5a8f058c4f93_16 : Rule := ⟨.encourage, "", none, "采取提前预约、箱体收集等方式收集运输装修垃圾"⟩
theorem rule_5a8f058c4f93_16 (e : Evidence) (c : Claim) :
    review check_5a8f058c4f93_16 e c = .matchesText ↔ applies check_5a8f058c4f93_16 e c :=
  matches_iff check_5a8f058c4f93_16 e c
example : tests check_5a8f058c4f93_16 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《合肥市拥军优属条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dad58619b6
原文节选
第二十八条（节选）　鼓励城镇退役士兵自谋职业。
鼓励事项
-/
def check_2947e2d52673_28 : Rule := ⟨.encourage, "", none, "城镇退役士兵自谋职业"⟩
theorem rule_2947e2d52673_28 (e : Evidence) (c : Claim) :
    review check_2947e2d52673_28 e c = .matchesText ↔ applies check_2947e2d52673_28 e c :=
  matches_iff check_2947e2d52673_28 e c
example : tests check_2947e2d52673_28 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《合肥市文物保护办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288ae68e419c
原文节选
第二十九条（节选）　鼓励非国有文物保护单位、文物保护点向公众开放。
鼓励事项
-/
def check_c88ce677dfa7_29 : Rule := ⟨.encourage, "", none, "非国有文物保护单位、文物保护点向公众开放"⟩
theorem rule_c88ce677dfa7_29 (e : Evidence) (c : Claim) :
    review check_c88ce677dfa7_29 e c = .matchesText ↔ applies check_c88ce677dfa7_29 e c :=
  matches_iff check_c88ce677dfa7_29 e c
example : tests check_c88ce677dfa7_29 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《合肥市机动车公共停车场条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196616e7b7744f9
原文节选
第二十五条（节选）　鼓励实行市场调节价管理的机动车公共停车场设置一定的免费停放时间。
鼓励事项
-/
def check_f48c7f0b6012_25 : Rule := ⟨.encourage, "", none, "实行市场调节价管理的机动车公共停车场设置一定的免费停放时间"⟩
theorem rule_f48c7f0b6012_25 (e : Evidence) (c : Claim) :
    review check_f48c7f0b6012_25 e c = .matchesText ↔ applies check_f48c7f0b6012_25 e c :=
  matches_iff check_f48c7f0b6012_25 e c
example : tests check_f48c7f0b6012_25 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《合肥市机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a084f8bb591004
原文节选
第十六条（节选）　鼓励国家机关、国有企事业单位和城乡公共交通、仓储物流、港口码头、出租汽车经营企业优先选用新能源动力的机动车和非道路移动机械。
鼓励事项
-/
def check_9fa3009e1518_16 : Rule := ⟨.encourage, "", none, "国家机关、国有企事业单位和城乡公共交通、仓储物流、港口码头、出租汽车经营企业优先选用新能源动力的机动车和非道路移动机械"⟩
theorem rule_9fa3009e1518_16 (e : Evidence) (c : Claim) :
    review check_9fa3009e1518_16 e c = .matchesText ↔ applies check_9fa3009e1518_16 e c :=
  matches_iff check_9fa3009e1518_16 e c
example : tests check_9fa3009e1518_16 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《合肥市水工程管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283fb11b7f2d
原文节选
第四条（节选）　鼓励单位和个人按照水利规划建设水工程。
鼓励事项
-/
def check_5f508ca6ec35_4 : Rule := ⟨.encourage, "", none, "单位和个人按照水利规划建设水工程"⟩
theorem rule_5f508ca6ec35_4 (e : Evidence) (c : Claim) :
    review check_5f508ca6ec35_4 e c = .matchesText ↔ applies check_5f508ca6ec35_4 e c :=
  matches_iff check_5f508ca6ec35_4 e c
example : tests check_5f508ca6ec35_4 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《合肥市消防条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c78a0e0306d9
原文节选
第三十七条（节选）　鼓励家庭、个人配备消防避难逃生装备和家用灭火器材。
鼓励事项
-/
def check_d236f17a97c9_37 : Rule := ⟨.encourage, "", none, "家庭、个人配备消防避难逃生装备和家用灭火器材"⟩
theorem rule_d236f17a97c9_37 (e : Evidence) (c : Claim) :
    review check_d236f17a97c9_37 e c = .matchesText ↔ applies check_d236f17a97c9_37 e c :=
  matches_iff check_d236f17a97c9_37 e c
example : tests check_d236f17a97c9_37 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《合肥市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f0180747d968d124d
原文节选
第二十二条（节选）　鼓励使用金属波纹管等专用连接软管。
鼓励事项
-/
def check_4025f028eb97_22 : Rule := ⟨.encourage, "", none, "使用金属波纹管等专用连接软管"⟩
theorem rule_4025f028eb97_22 (e : Evidence) (c : Claim) :
    review check_4025f028eb97_22 e c = .matchesText ↔ applies check_4025f028eb97_22 e c :=
  matches_iff check_4025f028eb97_22 e c
example : tests check_4025f028eb97_22 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《合肥市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f0180747d968d124d
原文节选
第三十七条（节选）　鼓励燃气经营企业和用户参加燃气事故类保险。
鼓励事项
-/
def check_4025f028eb97_37 : Rule := ⟨.encourage, "", none, "燃气经营企业和用户参加燃气事故类保险"⟩
theorem rule_4025f028eb97_37 (e : Evidence) (c : Claim) :
    review check_4025f028eb97_37 e c = .matchesText ↔ applies check_4025f028eb97_37 e c :=
  matches_iff check_4025f028eb97_37 e c
example : tests check_4025f028eb97_37 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《合肥市献血条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6e2138c7016e24c4b362001c
原文节选
第十九条（节选）　鼓励国家机关、企业事业单位、社会团体、医疗机构、高等院校等成立献血志愿服务队伍；
鼓励事项
-/
def check_4563cd8632d4_19 : Rule := ⟨.encourage, "", none, "国家机关、企业事业单位、社会团体、医疗机构、高等院校等成立献血志愿服务队伍"⟩
theorem rule_4563cd8632d4_19 (e : Evidence) (c : Claim) :
    review check_4563cd8632d4_19 e c = .matchesText ↔ applies check_4563cd8632d4_19 e c :=
  matches_iff check_4563cd8632d4_19 e c
example : tests check_4563cd8632d4_19 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《合肥市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188dcf28f1849e4
原文节选
第十一条（节选）　鼓励户外广告设施的设置人、使用人、发布人通过多种形式开展科普宣传。
鼓励事项
-/
def check_b98b59b26b32_11 : Rule := ⟨.encourage, "", none, "户外广告设施的设置人、使用人、发布人通过多种形式开展科普宣传"⟩
theorem rule_b98b59b26b32_11 (e : Evidence) (c : Claim) :
    review check_b98b59b26b32_11 e c = .matchesText ↔ applies check_b98b59b26b32_11 e c :=
  matches_iff check_b98b59b26b32_11 e c
example : tests check_b98b59b26b32_11 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《合肥市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188dcf28f1849e4
原文节选
第十九条（节选）　鼓励单位和个人将其具有科普功能的场所、设施、设备、作品、产品、信息等申报纳入科普资源库。
鼓励事项
-/
def check_b98b59b26b32_19 : Rule := ⟨.encourage, "", none, "单位和个人将其具有科普功能的场所、设施、设备、作品、产品、信息等申报纳入科普资源库"⟩
theorem rule_b98b59b26b32_19 (e : Evidence) (c : Claim) :
    review check_b98b59b26b32_19 e c = .matchesText ↔ applies check_b98b59b26b32_19 e c :=
  matches_iff check_b98b59b26b32_19 e c
example : tests check_b98b59b26b32_19 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《合肥市科技创新条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d2b4b048703ab
原文节选
第三十条（节选）　鼓励科技人才在高等院校、科研院所和企业间合理流动。
鼓励事项
-/
def check_9f4cb42d018c_30 : Rule := ⟨.encourage, "", none, "科技人才在高等院校、科研院所和企业间合理流动"⟩
theorem rule_9f4cb42d018c_30 (e : Evidence) (c : Claim) :
    review check_9f4cb42d018c_30 e c = .matchesText ↔ applies check_9f4cb42d018c_30 e c :=
  matches_iff check_9f4cb42d018c_30 e c
example : tests check_9f4cb42d018c_30 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《合肥市科技创新条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d2b4b048703ab
原文节选
第三十二条（节选）　鼓励商业银行等金融机构建立服务科技型企业的风险控制和激励考核体系；
鼓励事项
-/
def check_9f4cb42d018c_32 : Rule := ⟨.encourage, "", none, "商业银行等金融机构建立服务科技型企业的风险控制和激励考核体系"⟩
theorem rule_9f4cb42d018c_32 (e : Evidence) (c : Claim) :
    review check_9f4cb42d018c_32 e c = .matchesText ↔ applies check_9f4cb42d018c_32 e c :=
  matches_iff check_9f4cb42d018c_32 e c
example : tests check_9f4cb42d018c_32 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《合肥市科技创新条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d2b4b048703ab
原文节选
第三十八条（节选）　支持知识产权保险工作；
支持事项
-/
def check_9f4cb42d018c_38 : Rule := ⟨.support, "", none, "知识产权保险工作"⟩
theorem rule_9f4cb42d018c_38 (e : Evidence) (c : Claim) :
    review check_9f4cb42d018c_38 e c = .matchesText ↔ applies check_9f4cb42d018c_38 e c :=
  matches_iff check_9f4cb42d018c_38 e c
example : tests check_9f4cb42d018c_38 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《合肥市科技创新条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d2b4b048703ab
原文节选
第四十四条（节选）　支持开展创新创业大赛、职工技术创新成果评选、技能大赛等群众性科技创新活动。
支持事项
-/
def check_9f4cb42d018c_44 : Rule := ⟨.support, "", none, "开展创新创业大赛、职工技术创新成果评选、技能大赛等群众性科技创新活动"⟩
theorem rule_9f4cb42d018c_44 (e : Evidence) (c : Claim) :
    review check_9f4cb42d018c_44 e c = .matchesText ↔ applies check_9f4cb42d018c_44 e c :=
  matches_iff check_9f4cb42d018c_44 e c
example : tests check_9f4cb42d018c_44 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《合肥市绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281e18f65f65
原文节选
第二十六条（节选）　鼓励建筑节能服务机构为建筑的运营和民用建筑节能改造提供合同能源管理服务。
鼓励事项
-/
def check_70211215ceab_26 : Rule := ⟨.encourage, "", none, "建筑节能服务机构为建筑的运营和民用建筑节能改造提供合同能源管理服务"⟩
theorem rule_70211215ceab_26 (e : Evidence) (c : Claim) :
    review check_70211215ceab_26 e c = .matchesText ↔ applies check_70211215ceab_26 e c :=
  matches_iff check_70211215ceab_26 e c
example : tests check_70211215ceab_26 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《合肥市绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281e18f65f65
原文节选
第四十五条（节选）　鼓励行业组织、科研机构、高等院校等单位开展绿色建筑科技研发、技术推广、宣传培训、咨询服务、绿色建材评价和建筑能效评估等活动。
鼓励事项
-/
def check_70211215ceab_45 : Rule := ⟨.encourage, "", none, "行业组织、科研机构、高等院校等单位开展绿色建筑科技研发、技术推广、宣传培训、咨询服务、绿色建材评价和建筑能效评估等活动"⟩
theorem rule_70211215ceab_45 (e : Evidence) (c : Claim) :
    review check_70211215ceab_45 e c = .matchesText ↔ applies check_70211215ceab_45 e c :=
  matches_iff check_70211215ceab_45 e c
example : tests check_70211215ceab_45 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
