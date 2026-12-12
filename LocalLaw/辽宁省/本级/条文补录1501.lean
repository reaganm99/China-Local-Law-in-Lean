import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《中国（辽宁）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce1280168829a589f172a
原文节选
第二十六条（节选）　支持区内银行按照有关规定发放境外项目人民币贷款。
支持事项
-/
def check_717d784f77f3_26 : Rule := ⟨.support, "", none, "区内银行按照有关规定发放境外项目人民币贷款"⟩
theorem rule_717d784f77f3_26 (e : Evidence) (c : Claim) :
    review check_717d784f77f3_26 e c = .matchesText ↔ applies check_717d784f77f3_26 e c :=
  matches_iff check_717d784f77f3_26 e c
example : tests check_717d784f77f3_26 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《中国（辽宁）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce1280168829a589f172a
原文节选
第二十九条（节选）　鼓励跨国企业在区内设立整合物流、贸易、结算等功能的运营中心和区域性总部。
鼓励事项
-/
def check_717d784f77f3_29 : Rule := ⟨.encourage, "", none, "跨国企业在区内设立整合物流、贸易、结算等功能的运营中心和区域性总部"⟩
theorem rule_717d784f77f3_29 (e : Evidence) (c : Claim) :
    review check_717d784f77f3_29 e c = .matchesText ↔ applies check_717d784f77f3_29 e c :=
  matches_iff check_717d784f77f3_29 e c
example : tests check_717d784f77f3_29 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《辽宁沿海经济带发展促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8b35a3956
原文节选
第十九条（节选）　支持在重点区域设立为中小企业创新创业服务的创业投资机构和小额贷款公司。
支持事项
-/
def check_0021bdbda01c_19 : Rule := ⟨.support, "", none, "在重点区域设立为中小企业创新创业服务的创业投资机构和小额贷款公司"⟩
theorem rule_0021bdbda01c_19 (e : Evidence) (c : Claim) :
    review check_0021bdbda01c_19 e c = .matchesText ↔ applies check_0021bdbda01c_19 e c :=
  matches_iff check_0021bdbda01c_19 e c
example : tests check_0021bdbda01c_19 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《辽宁省中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00dae5018c1fe608a873ea
原文节选
第三十三条（节选）　鼓励中医药企业研发、推广中药保健品、化妆品等产品；
鼓励事项
-/
def check_83c1cf6cfbdb_33 : Rule := ⟨.encourage, "", none, "中医药企业研发、推广中药保健品、化妆品等产品"⟩
theorem rule_83c1cf6cfbdb_33 (e : Evidence) (c : Claim) :
    review check_83c1cf6cfbdb_33 e c = .matchesText ↔ applies check_83c1cf6cfbdb_33 e c :=
  matches_iff check_83c1cf6cfbdb_33 e c
example : tests check_83c1cf6cfbdb_33 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《辽宁省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a75c8673b0f97
原文节选
第四十六条（节选）　鼓励和支持金融机构面向农户、新型农业经营主体、农村中小企业等开展普惠金融服务。
鼓励与支持事项
-/
def check_eb0bbe4c8b6d_46 : Rule := ⟨.both, "", none, "金融机构面向农户、新型农业经营主体、农村中小企业等开展普惠金融服务"⟩
theorem rule_eb0bbe4c8b6d_46 (e : Evidence) (c : Claim) :
    review check_eb0bbe4c8b6d_46 e c = .matchesText ↔ applies check_eb0bbe4c8b6d_46 e c :=
  matches_iff check_eb0bbe4c8b6d_46 e c
example : tests check_eb0bbe4c8b6d_46 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《辽宁省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193ec6834103779
原文节选
第九条（节选）　鼓励社会力量参与人力资源市场建设。
鼓励事项
-/
def check_7dddee3249dd_9 : Rule := ⟨.encourage, "", none, "社会力量参与人力资源市场建设"⟩
theorem rule_7dddee3249dd_9 (e : Evidence) (c : Claim) :
    review check_7dddee3249dd_9 e c = .matchesText ↔ applies check_7dddee3249dd_9 e c :=
  matches_iff check_7dddee3249dd_9 e c
example : tests check_7dddee3249dd_9 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《辽宁省企业权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101710b77081e08e3
原文节选
第十九条（节选）　鼓励、支持企业根据实际需求自主引进高层次、高技能人才。
鼓励与支持事项
-/
def check_53e4e1419acc_19 : Rule := ⟨.both, "", none, "企业根据实际需求自主引进高层次、高技能人才"⟩
theorem rule_53e4e1419acc_19 (e : Evidence) (c : Claim) :
    review check_53e4e1419acc_19 e c = .matchesText ↔ applies check_53e4e1419acc_19 e c :=
  matches_iff check_53e4e1419acc_19 e c
example : tests check_53e4e1419acc_19 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《辽宁省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a1b15e5757fde
原文节选
第五十七条（节选）　鼓励境外学生来本省学习、实习。
鼓励事项
-/
def check_40647c718fb4_57 : Rule := ⟨.encourage, "", none, "境外学生来本省学习、实习"⟩
theorem rule_40647c718fb4_57 (e : Evidence) (c : Claim) :
    review check_40647c718fb4_57 e c = .matchesText ↔ applies check_40647c718fb4_57 e c :=
  matches_iff check_40647c718fb4_57 e c
example : tests check_40647c718fb4_57 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《辽宁省促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b2e4aa83232a2
原文节选
第十条（节选）　鼓励小额贷款公司面向中小企业提供信贷服务。
鼓励事项
-/
def check_4a38d5e67beb_10 : Rule := ⟨.encourage, "", none, "小额贷款公司面向中小企业提供信贷服务"⟩
theorem rule_4a38d5e67beb_10 (e : Evidence) (c : Claim) :
    review check_4a38d5e67beb_10 e c = .matchesText ↔ applies check_4a38d5e67beb_10 e c :=
  matches_iff check_4a38d5e67beb_10 e c
example : tests check_4a38d5e67beb_10 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《辽宁省促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b2e4aa83232a2
原文节选
第十一条（节选）　鼓励中小企业上市融资。
鼓励事项
-/
def check_4a38d5e67beb_11 : Rule := ⟨.encourage, "", none, "中小企业上市融资"⟩
theorem rule_4a38d5e67beb_11 (e : Evidence) (c : Claim) :
    review check_4a38d5e67beb_11 e c = .matchesText ↔ applies check_4a38d5e67beb_11 e c :=
  matches_iff check_4a38d5e67beb_11 e c
example : tests check_4a38d5e67beb_11 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《辽宁省促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b2e4aa83232a2
原文节选
第二十二条（节选）　支持有条件的中小企业申报国家、省、市级企业技术中心。
支持事项
-/
def check_4a38d5e67beb_22 : Rule := ⟨.support, "", some "有条件的", "中小企业申报国家、省、市级企业技术中心"⟩
theorem rule_4a38d5e67beb_22 (e : Evidence) (c : Claim) :
    review check_4a38d5e67beb_22 e c = .matchesText ↔ applies check_4a38d5e67beb_22 e c :=
  matches_iff check_4a38d5e67beb_22 e c
example : tests check_4a38d5e67beb_22 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《辽宁省促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b2e4aa83232a2
原文节选
第二十八条（节选）　鼓励中小企业采取收购、兼并、控股、参股、租赁等形式参与国有企业重组。
鼓励事项
-/
def check_4a38d5e67beb_28 : Rule := ⟨.encourage, "", none, "中小企业采取收购、兼并、控股、参股、租赁等形式参与国有企业重组"⟩
theorem rule_4a38d5e67beb_28 (e : Evidence) (c : Claim) :
    review check_4a38d5e67beb_28 e c = .matchesText ↔ applies check_4a38d5e67beb_28 e c :=
  matches_iff check_4a38d5e67beb_28 e c
example : tests check_4a38d5e67beb_28 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《辽宁省促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b2e4aa83232a2
原文节选
第三十条（节选）　支持中小企业制定和采用先进的企业标准。
支持事项
-/
def check_4a38d5e67beb_30 : Rule := ⟨.support, "", none, "中小企业制定和采用先进的企业标准"⟩
theorem rule_4a38d5e67beb_30 (e : Evidence) (c : Claim) :
    review check_4a38d5e67beb_30 e c = .matchesText ↔ applies check_4a38d5e67beb_30 e c :=
  matches_iff check_4a38d5e67beb_30 e c
example : tests check_4a38d5e67beb_30 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《辽宁省促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b2e4aa83232a2
原文节选
第三十四条（节选）　鼓励科研院所、大专院校和各类培训机构对中小企业经营管理人员、市场营销人员、生产技术人员进行法律法规、经营管理、职业技能等方面的培训。
鼓励事项
-/
def check_4a38d5e67beb_34 : Rule := ⟨.encourage, "", none, "科研院所、大专院校和各类培训机构对中小企业经营管理人员、市场营销人员、生产技术人员进行法律法规、经营管理、职业技能等方面的培训"⟩
theorem rule_4a38d5e67beb_34 (e : Evidence) (c : Claim) :
    review check_4a38d5e67beb_34 e c = .matchesText ↔ applies check_4a38d5e67beb_34 e c :=
  matches_iff check_4a38d5e67beb_34 e c
example : tests check_4a38d5e67beb_34 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《辽宁省全民健身条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101723ae40ada59ec
原文节选
第三十四条（节选）　鼓励对全民健身事业的捐赠和赞助。
鼓励事项
-/
def check_8524f5f043c9_34 : Rule := ⟨.encourage, "", none, "对全民健身事业的捐赠和赞助"⟩
theorem rule_8524f5f043c9_34 (e : Evidence) (c : Claim) :
    review check_8524f5f043c9_34 e c = .matchesText ↔ applies check_8524f5f043c9_34 e c :=
  matches_iff check_8524f5f043c9_34 e c
example : tests check_8524f5f043c9_34 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《辽宁省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a09458b3e30917
原文节选
第二十三条（节选）　鼓励通过邻里互助、亲友相助、志愿服务等模式发展互助养老服务。
鼓励事项
-/
def check_a83ad8cdf931_23 : Rule := ⟨.encourage, "", none, "通过邻里互助、亲友相助、志愿服务等模式发展互助养老服务"⟩
theorem rule_a83ad8cdf931_23 (e : Evidence) (c : Claim) :
    review check_a83ad8cdf931_23 e c = .matchesText ↔ applies check_a83ad8cdf931_23 e c :=
  matches_iff check_a83ad8cdf931_23 e c
example : tests check_a83ad8cdf931_23 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《辽宁省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a09458b3e30917
原文节选
第二十五条（节选）　鼓励利用村级养老服务设施发展农村互助养老服务。
鼓励事项
-/
def check_a83ad8cdf931_25 : Rule := ⟨.encourage, "", none, "利用村级养老服务设施发展农村互助养老服务"⟩
theorem rule_a83ad8cdf931_25 (e : Evidence) (c : Claim) :
    review check_a83ad8cdf931_25 e c = .matchesText ↔ applies check_a83ad8cdf931_25 e c :=
  matches_iff check_a83ad8cdf931_25 e c
example : tests check_a83ad8cdf931_25 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《辽宁省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a09458b3e30917
原文节选
第五十五条（节选）　支持企业在社区养老服务设施或者其他公共服务设施开展康复辅助器具展示、体验、租赁等服务。
支持事项
-/
def check_a83ad8cdf931_55 : Rule := ⟨.support, "", none, "企业在社区养老服务设施或者其他公共服务设施开展康复辅助器具展示、体验、租赁等服务"⟩
theorem rule_a83ad8cdf931_55 (e : Evidence) (c : Claim) :
    review check_a83ad8cdf931_55 e c = .matchesText ↔ applies check_a83ad8cdf931_55 e c :=
  matches_iff check_a83ad8cdf931_55 e c
example : tests check_a83ad8cdf931_55 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《辽宁省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a09458b3e30917
原文节选
第五十六条（节选）　鼓励和支持开发广播电视和网络视听适老化服务和文化产品。
鼓励与支持事项
-/
def check_a83ad8cdf931_56 : Rule := ⟨.both, "", none, "开发广播电视和网络视听适老化服务和文化产品"⟩
theorem rule_a83ad8cdf931_56 (e : Evidence) (c : Claim) :
    review check_a83ad8cdf931_56 e c = .matchesText ↔ applies check_a83ad8cdf931_56 e c :=
  matches_iff check_a83ad8cdf931_56 e c
example : tests check_a83ad8cdf931_56 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《辽宁省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a09458b3e30917
原文节选
第六十三条（节选）　鼓励商业保险机构开发适合老年人实际需求的健康保险、意外伤害保险等产品。
鼓励事项
-/
def check_a83ad8cdf931_63 : Rule := ⟨.encourage, "", none, "商业保险机构开发适合老年人实际需求的健康保险、意外伤害保险等产品"⟩
theorem rule_a83ad8cdf931_63 (e : Evidence) (c : Claim) :
    review check_a83ad8cdf931_63 e c = .matchesText ↔ applies check_a83ad8cdf931_63 e c :=
  matches_iff check_a83ad8cdf931_63 e c
example : tests check_a83ad8cdf931_63 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《辽宁省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a09458b3e30917
原文节选
第六十七条（节选）　鼓励和支持各类社会组织、机构和个人依法开展、参与养老志愿服务活动。
鼓励与支持事项
-/
def check_a83ad8cdf931_67 : Rule := ⟨.both, "", none, "各类社会组织、机构和个人依法开展、参与养老志愿服务活动"⟩
theorem rule_a83ad8cdf931_67 (e : Evidence) (c : Claim) :
    review check_a83ad8cdf931_67 e c = .matchesText ↔ applies check_a83ad8cdf931_67 e c :=
  matches_iff check_a83ad8cdf931_67 e c
example : tests check_a83ad8cdf931_67 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《辽宁省农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612853ff42138b
原文节选
第六条（节选）　鼓励农民、农业生产经营组织购买先进适用的农业机械。
鼓励事项
-/
def check_fe950581c609_6 : Rule := ⟨.encourage, "", none, "农民、农业生产经营组织购买先进适用的农业机械"⟩
theorem rule_fe950581c609_6 (e : Evidence) (c : Claim) :
    review check_fe950581c609_6 e c = .matchesText ↔ applies check_fe950581c609_6 e c :=
  matches_iff check_fe950581c609_6 e c
example : tests check_fe950581c609_6 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《辽宁省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b348a78c77c74
原文节选
第六条（节选）　鼓励和支持企业事业单位、社会组织和个人通过出资、捐赠、志愿服务等方式参与反家庭暴力工作。
鼓励与支持事项
-/
def check_d7cc887e46a1_6 : Rule := ⟨.both, "", none, "企业事业单位、社会组织和个人通过出资、捐赠、志愿服务等方式参与反家庭暴力工作"⟩
theorem rule_d7cc887e46a1_6 (e : Evidence) (c : Claim) :
    review check_d7cc887e46a1_6 e c = .matchesText ↔ applies check_d7cc887e46a1_6 e c :=
  matches_iff check_d7cc887e46a1_6 e c
example : tests check_d7cc887e46a1_6 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《辽宁省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b348a78c77c74
原文节选
第二十二条（节选）　鼓励有条件的居民委员会、村民委员会、社区服务机构为受害人提供应急庇护救助服务。
鼓励事项
-/
def check_d7cc887e46a1_22 : Rule := ⟨.encourage, "", some "有条件的", "居民委员会、村民委员会、社区服务机构为受害人提供应急庇护救助服务"⟩
theorem rule_d7cc887e46a1_22 (e : Evidence) (c : Claim) :
    review check_d7cc887e46a1_22 e c = .matchesText ↔ applies check_d7cc887e46a1_22 e c :=
  matches_iff check_d7cc887e46a1_22 e c
example : tests check_d7cc887e46a1_22 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《辽宁省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b348a78c77c74
原文节选
第二十五条（节选）　鼓励司法鉴定机构对经济困难的家庭暴力受害人减免司法鉴定费用。
鼓励事项
-/
def check_d7cc887e46a1_25 : Rule := ⟨.encourage, "", none, "司法鉴定机构对经济困难的家庭暴力受害人减免司法鉴定费用"⟩
theorem rule_d7cc887e46a1_25 (e : Evidence) (c : Claim) :
    review check_d7cc887e46a1_25 e c = .matchesText ↔ applies check_d7cc887e46a1_25 e c :=
  matches_iff check_d7cc887e46a1_25 e c
example : tests check_d7cc887e46a1_25 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《辽宁省古生物化石保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0adb1b508bd
原文节选
第十六条（节选）　鼓励单位和个人将收藏的化石捐赠给国有化石博物馆或者其他符合规定条件的化石收藏单位收藏。
鼓励事项
-/
def check_936531c486b1_16 : Rule := ⟨.encourage, "", none, "单位和个人将收藏的化石捐赠给国有化石博物馆或者其他符合规定条件的化石收藏单位收藏"⟩
theorem rule_936531c486b1_16 (e : Evidence) (c : Claim) :
    review check_936531c486b1_16 e c = .matchesText ↔ applies check_936531c486b1_16 e c :=
  matches_iff check_936531c486b1_16 e c
example : tests check_936531c486b1_16 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《辽宁省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019325530cb6751c
原文节选
第十一条（节选）　鼓励、支持企业事业单位和其他生产经营者积极推进无废园区、无废厂区、无废景区等建设。
鼓励与支持事项
-/
def check_4ccffeecb6d9_11 : Rule := ⟨.both, "", none, "企业事业单位和其他生产经营者积极推进无废园区、无废厂区、无废景区等建设"⟩
theorem rule_4ccffeecb6d9_11 (e : Evidence) (c : Claim) :
    review check_4ccffeecb6d9_11 e c = .matchesText ↔ applies check_4ccffeecb6d9_11 e c :=
  matches_iff check_4ccffeecb6d9_11 e c
example : tests check_4ccffeecb6d9_11 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《辽宁省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019325530cb6751c
原文节选
第四十三条（节选）　鼓励秸秆综合利用的单位和其他生产经营者引进开发先进实用的秸秆收集、贮存、运输、利用技术工艺和装备。
鼓励事项
-/
def check_4ccffeecb6d9_43 : Rule := ⟨.encourage, "", none, "秸秆综合利用的单位和其他生产经营者引进开发先进实用的秸秆收集、贮存、运输、利用技术工艺和装备"⟩
theorem rule_4ccffeecb6d9_43 (e : Evidence) (c : Claim) :
    review check_4ccffeecb6d9_43 e c = .matchesText ↔ applies check_4ccffeecb6d9_43 e c :=
  matches_iff check_4ccffeecb6d9_43 e c
example : tests check_4ccffeecb6d9_43 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《辽宁省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019325530cb6751c
原文节选
第四十四条（节选）　鼓励和支持开发、生产、销售、使用可降解且无害的农用薄膜。
鼓励与支持事项
-/
def check_4ccffeecb6d9_44 : Rule := ⟨.both, "", none, "开发、生产、销售、使用可降解且无害的农用薄膜"⟩
theorem rule_4ccffeecb6d9_44 (e : Evidence) (c : Claim) :
    review check_4ccffeecb6d9_44 e c = .matchesText ↔ applies check_4ccffeecb6d9_44 e c :=
  matches_iff check_4ccffeecb6d9_44 e c
example : tests check_4ccffeecb6d9_44 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《辽宁省地下水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017202bdcc10323c
原文节选
第六条（节选）　鼓励和支持保护地下水资源的先进科学技术的研究、推广和应用。
鼓励与支持事项
-/
def check_696461d51eb4_6 : Rule := ⟨.both, "", none, "保护地下水资源的先进科学技术的研究、推广和应用"⟩
theorem rule_696461d51eb4_6 (e : Evidence) (c : Claim) :
    review check_696461d51eb4_6 e c = .matchesText ↔ applies check_696461d51eb4_6 e c :=
  matches_iff check_696461d51eb4_6 e c
example : tests check_696461d51eb4_6 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《辽宁省城市供热条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a1b16b6fe7375
原文节选
第五条（节选）　鼓励商场、宾馆、医院、学校等场所采用清洁高效供热方式。
鼓励事项
-/
def check_0020b69fd860_5 : Rule := ⟨.encourage, "", none, "商场、宾馆、医院、学校等场所采用清洁高效供热方式"⟩
theorem rule_0020b69fd860_5 (e : Evidence) (c : Claim) :
    review check_0020b69fd860_5 e c = .matchesText ↔ applies check_0020b69fd860_5 e c :=
  matches_iff check_0020b69fd860_5 e c
example : tests check_0020b69fd860_5 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《辽宁省学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a6c0a6d57
原文节选
第三十条（节选）　鼓励幼儿园接收有接受教育训练能力的残疾儿童入园。
鼓励事项
-/
def check_c9f258317277_30 : Rule := ⟨.encourage, "", none, "幼儿园接收有接受教育训练能力的残疾儿童入园"⟩
theorem rule_c9f258317277_30 (e : Evidence) (c : Claim) :
    review check_c9f258317277_30 e c = .matchesText ↔ applies check_c9f258317277_30 e c :=
  matches_iff check_c9f258317277_30 e c
example : tests check_c9f258317277_30 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《辽宁省实施《中华人民共和国促进科技成果转化法》规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286130c3204f
原文节选
第十一条（节选）　支持科技服务机构和企业开展研究开发、成果转化、检验检测认证、创业孵化、知识产权、科技咨询、科技金融等专业科技服务。
支持事项
-/
def check_41c39ffe8a20_11 : Rule := ⟨.support, "", none, "科技服务机构和企业开展研究开发、成果转化、检验检测认证、创业孵化、知识产权、科技咨询、科技金融等专业科技服务"⟩
theorem rule_41c39ffe8a20_11 (e : Evidence) (c : Claim) :
    review check_41c39ffe8a20_11 e c = .matchesText ↔ applies check_41c39ffe8a20_11 e c :=
  matches_iff check_41c39ffe8a20_11 e c
example : tests check_41c39ffe8a20_11 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《辽宁省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128673f792600
原文节选
第十一条（节选）　鼓励和支持农民兴办各种形式和各种专业的群众性科技组织。
鼓励与支持事项
-/
def check_32defba479e6_11 : Rule := ⟨.both, "", none, "农民兴办各种形式和各种专业的群众性科技组织"⟩
theorem rule_32defba479e6_11 (e : Evidence) (c : Claim) :
    review check_32defba479e6_11 e c = .matchesText ↔ applies check_32defba479e6_11 e c :=
  matches_iff check_32defba479e6_11 e c
example : tests check_32defba479e6_11 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《辽宁省实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b2e4d471932ce
原文节选
第十三条（节选）　鼓励大专院校、科研机构和农业技术推广机构与农民专业合作社联合开展技术研发、试验、示范和推广等合作。
鼓励事项
-/
def check_7ce4974ab7a9_13 : Rule := ⟨.encourage, "", none, "大专院校、科研机构和农业技术推广机构与农民专业合作社联合开展技术研发、试验、示范和推广等合作"⟩
theorem rule_7ce4974ab7a9_13 (e : Evidence) (c : Claim) :
    review check_7ce4974ab7a9_13 e c = .matchesText ↔ applies check_7ce4974ab7a9_13 e c :=
  matches_iff check_7ce4974ab7a9_13 e c
example : tests check_7ce4974ab7a9_13 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《辽宁省实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b2e4d471932ce
原文节选
第十七条（节选）　鼓励高校毕业生和其他管理、技术人才到农民专业合作社工作。
鼓励事项
-/
def check_7ce4974ab7a9_17 : Rule := ⟨.encourage, "", none, "高校毕业生和其他管理、技术人才到农民专业合作社工作"⟩
theorem rule_7ce4974ab7a9_17 (e : Evidence) (c : Claim) :
    review check_7ce4974ab7a9_17 e c = .matchesText ↔ applies check_7ce4974ab7a9_17 e c :=
  matches_iff check_7ce4974ab7a9_17 e c
example : tests check_7ce4974ab7a9_17 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《辽宁省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280984c34b60
原文节选
第七条（节选）　鼓励残疾人自尊、自信、自强、自立。
鼓励事项
-/
def check_2bc7a145b9b5_7 : Rule := ⟨.encourage, "", none, "残疾人自尊、自信、自强、自立"⟩
theorem rule_2bc7a145b9b5_7 (e : Evidence) (c : Claim) :
    review check_2bc7a145b9b5_7 e c = .matchesText ↔ applies check_2bc7a145b9b5_7 e c :=
  matches_iff check_2bc7a145b9b5_7 e c
example : tests check_2bc7a145b9b5_7 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《辽宁省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280984c34b60
原文节选
第二十条（节选）　鼓励残疾人自主创业。
鼓励事项
-/
def check_2bc7a145b9b5_20 : Rule := ⟨.encourage, "", none, "残疾人自主创业"⟩
theorem rule_2bc7a145b9b5_20 (e : Evidence) (c : Claim) :
    review check_2bc7a145b9b5_20 e c = .matchesText ↔ applies check_2bc7a145b9b5_20 e c :=
  matches_iff check_2bc7a145b9b5_20 e c
example : tests check_2bc7a145b9b5_20 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《辽宁省实施《中华人民共和国献血法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2e474f2f2ce4
原文节选
第三条（节选）　鼓励国家工作人员、现役军人和高等学校在校学生率先献血。
鼓励事项
-/
def check_cb6714bc0a13_3 : Rule := ⟨.encourage, "", none, "国家工作人员、现役军人和高等学校在校学生率先献血"⟩
theorem rule_cb6714bc0a13_3 (e : Evidence) (c : Claim) :
    review check_cb6714bc0a13_3 e c = .matchesText ↔ applies check_cb6714bc0a13_3 e c :=
  matches_iff check_cb6714bc0a13_3 e c
example : tests check_cb6714bc0a13_3 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《辽宁省实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197969600334d1c
原文节选
第七条（节选）　鼓励自然人、法人以及其他组织参与红十字志愿服务。
鼓励事项
-/
def check_1a986b50da23_7 : Rule := ⟨.encourage, "", none, "自然人、法人以及其他组织参与红十字志愿服务"⟩
theorem rule_1a986b50da23_7 (e : Evidence) (c : Claim) :
    review check_1a986b50da23_7 e c = .matchesText ↔ applies check_1a986b50da23_7 e c :=
  matches_iff check_1a986b50da23_7 e c
example : tests check_1a986b50da23_7 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《辽宁省就业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612862ca1421d6
原文节选
第二十八条（节选）　鼓励社会力量兴办各类职业（技工）院校和职业技能培训机构。
鼓励事项
-/
def check_baf4a6cf44c1_28 : Rule := ⟨.encourage, "", none, "社会力量兴办各类职业（技工）院校和职业技能培训机构"⟩
theorem rule_baf4a6cf44c1_28 (e : Evidence) (c : Claim) :
    review check_baf4a6cf44c1_28 e c = .matchesText ↔ applies check_baf4a6cf44c1_28 e c :=
  matches_iff check_baf4a6cf44c1_28 e c
example : tests check_baf4a6cf44c1_28 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《辽宁省开发区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016882ab90dc1771
原文节选
第十八条（节选）　鼓励科技含量高、投资强度高、产出效益高、产业关联度高、具有自主知识产权的项目进入开发区。
鼓励事项
-/
def check_520b224087ac_18 : Rule := ⟨.encourage, "", none, "科技含量高、投资强度高、产出效益高、产业关联度高、具有自主知识产权的项目进入开发区"⟩
theorem rule_520b224087ac_18 (e : Evidence) (c : Claim) :
    review check_520b224087ac_18 e c = .matchesText ↔ applies check_520b224087ac_18 e c :=
  matches_iff check_520b224087ac_18 e c
example : tests check_520b224087ac_18 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《辽宁省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d7c5440fc2cce
原文节选
第三十条（节选）　鼓励国家机关、企业事业单位、社会团体、其他组织和个人创作、传播有益于文明行为促进的文学艺术、自然科学和社会科学等作品。
鼓励事项
-/
def check_20b8f0a91543_30 : Rule := ⟨.encourage, "", none, "国家机关、企业事业单位、社会团体、其他组织和个人创作、传播有益于文明行为促进的文学艺术、自然科学和社会科学等作品"⟩
theorem rule_20b8f0a91543_30 (e : Evidence) (c : Claim) :
    review check_20b8f0a91543_30 e c = .matchesText ↔ applies check_20b8f0a91543_30 e c :=
  matches_iff check_20b8f0a91543_30 e c
example : tests check_20b8f0a91543_30 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《辽宁省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016efea803ae5935
原文节选
第十二条（节选）　鼓励企业组建旅游产业集团和实行股份制改革。
鼓励事项
-/
def check_590508e1bd80_12 : Rule := ⟨.encourage, "", none, "企业组建旅游产业集团和实行股份制改革"⟩
theorem rule_590508e1bd80_12 (e : Evidence) (c : Claim) :
    review check_590508e1bd80_12 e c = .matchesText ↔ applies check_590508e1bd80_12 e c :=
  matches_iff check_590508e1bd80_12 e c
example : tests check_590508e1bd80_12 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《辽宁省档案条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193255741443d57
原文节选
第五条（节选）　支持高等院校、职业学校设立档案学等相关专业。
支持事项
-/
def check_d721387f8041_5 : Rule := ⟨.support, "", none, "高等院校、职业学校设立档案学等相关专业"⟩
theorem rule_d721387f8041_5 (e : Evidence) (c : Claim) :
    review check_d721387f8041_5 e c = .matchesText ↔ applies check_d721387f8041_5 e c :=
  matches_iff check_d721387f8041_5 e c
example : tests check_d721387f8041_5 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《辽宁省档案条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193255741443d57
原文节选
第六条（节选）　鼓励、支持在档案领域开展跨区域、跨行业和国际交流与合作。
鼓励与支持事项
-/
def check_d721387f8041_6 : Rule := ⟨.both, "", none, "在档案领域开展跨区域、跨行业和国际交流与合作"⟩
theorem rule_d721387f8041_6 (e : Evidence) (c : Claim) :
    review check_d721387f8041_6 e c = .matchesText ↔ applies check_d721387f8041_6 e c :=
  matches_iff check_d721387f8041_6 e c
example : tests check_d721387f8041_6 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《辽宁省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168829fb94c170a
原文节选
第二十八条（节选）　鼓励单位和个人参与气象灾害防御志愿服务。
鼓励事项
-/
def check_bb2b6795256d_28 : Rule := ⟨.encourage, "", none, "单位和个人参与气象灾害防御志愿服务"⟩
theorem rule_bb2b6795256d_28 (e : Evidence) (c : Claim) :
    review check_bb2b6795256d_28 e c = .matchesText ↔ applies check_bb2b6795256d_28 e c :=
  matches_iff check_bb2b6795256d_28 e c
example : tests check_bb2b6795256d_28 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《辽宁省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b29a2f3411ca8
原文节选
第十七条（节选）　鼓励有条件的水利工程采取先建后补、代建制、全过程咨询、工程总承包等建设方式。
鼓励事项
-/
def check_9e757a629462_17 : Rule := ⟨.encourage, "", some "有条件的", "水利工程采取先建后补、代建制、全过程咨询、工程总承包等建设方式"⟩
theorem rule_9e757a629462_17 (e : Evidence) (c : Claim) :
    review check_9e757a629462_17 e c = .matchesText ↔ applies check_9e757a629462_17 e c :=
  matches_iff check_9e757a629462_17 e c
example : tests check_9e757a629462_17 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《辽宁省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b29a2f3411ca8
原文节选
第二十九条（节选）　鼓励通过政府购买服务等方式引进社会力量参与运行维护。
鼓励事项
-/
def check_9e757a629462_29 : Rule := ⟨.encourage, "", none, "通过政府购买服务等方式引进社会力量参与运行维护"⟩
theorem rule_9e757a629462_29 (e : Evidence) (c : Claim) :
    review check_9e757a629462_29 e c = .matchesText ↔ applies check_9e757a629462_29 e c :=
  matches_iff check_9e757a629462_29 e c
example : tests check_9e757a629462_29 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《辽宁省法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc930172930c5de80d00
原文节选
第四条（节选）　鼓励企业、社会组织和公民对法治宣传教育工作进行公益性投入。
鼓励事项
-/
def check_5723ff26baf8_4 : Rule := ⟨.encourage, "", none, "企业、社会组织和公民对法治宣传教育工作进行公益性投入"⟩
theorem rule_5723ff26baf8_4 (e : Evidence) (c : Claim) :
    review check_5723ff26baf8_4 e c = .matchesText ↔ applies check_5723ff26baf8_4 e c :=
  matches_iff check_5723ff26baf8_4 e c
example : tests check_5723ff26baf8_4 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《辽宁省法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc930172930c5de80d00
原文节选
第三十条（节选）　鼓励人民团体、企业事业单位和其他社会组织运用微信、微视频、移动客户端等互联网传播平台开展法治宣传教育活动。
鼓励事项
-/
def check_5723ff26baf8_30 : Rule := ⟨.encourage, "", none, "人民团体、企业事业单位和其他社会组织运用微信、微视频、移动客户端等互联网传播平台开展法治宣传教育活动"⟩
theorem rule_5723ff26baf8_30 (e : Evidence) (c : Claim) :
    review check_5723ff26baf8_30 e c = .matchesText ↔ applies check_5723ff26baf8_30 e c :=
  matches_iff check_5723ff26baf8_30 e c
example : tests check_5723ff26baf8_30 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《辽宁省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818225814401825da9490e2d96
原文节选
第二十八条（节选）　鼓励高层建筑的所有人、管理人或者使用人配备缓降器、软梯和防毒面具等避难救生设施。
鼓励事项
-/
def check_7de84bb45287_28 : Rule := ⟨.encourage, "", none, "高层建筑的所有人、管理人或者使用人配备缓降器、软梯和防毒面具等避难救生设施"⟩
theorem rule_7de84bb45287_28 (e : Evidence) (c : Claim) :
    review check_7de84bb45287_28 e c = .matchesText ↔ applies check_7de84bb45287_28 e c :=
  matches_iff check_7de84bb45287_28 e c
example : tests check_7de84bb45287_28 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《辽宁省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818225814401825da9490e2d96
原文节选
第三十四条（节选）　鼓励在居民住宅户内安装独立式火灾探测报警器。
鼓励事项
-/
def check_7de84bb45287_34 : Rule := ⟨.encourage, "", none, "在居民住宅户内安装独立式火灾探测报警器"⟩
theorem rule_7de84bb45287_34 (e : Evidence) (c : Claim) :
    review check_7de84bb45287_34 e c = .matchesText ↔ applies check_7de84bb45287_34 e c :=
  matches_iff check_7de84bb45287_34 e c
example : tests check_7de84bb45287_34 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《辽宁省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818225814401825da9490e2d96
原文节选
第六十条（节选）　鼓励相关单位在行业管理、信用监管、保险服务等方面利用消防大数据成果。
鼓励事项
-/
def check_7de84bb45287_60 : Rule := ⟨.encourage, "", none, "相关单位在行业管理、信用监管、保险服务等方面利用消防大数据成果"⟩
theorem rule_7de84bb45287_60 (e : Evidence) (c : Claim) :
    review check_7de84bb45287_60 e c = .matchesText ↔ applies check_7de84bb45287_60 e c :=
  matches_iff check_7de84bb45287_60 e c
example : tests check_7de84bb45287_60 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《辽宁省牛河梁遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b341cc2086fa9
原文节选
第十六条（节选）　鼓励运用现代科技手段实施牛河梁遗址数字化保护、监测、展示和传播。
鼓励事项
-/
def check_0d324779ffc9_16 : Rule := ⟨.encourage, "", none, "运用现代科技手段实施牛河梁遗址数字化保护、监测、展示和传播"⟩
theorem rule_0d324779ffc9_16 (e : Evidence) (c : Claim) :
    review check_0d324779ffc9_16 e c = .matchesText ↔ applies check_0d324779ffc9_16 e c :=
  matches_iff check_0d324779ffc9_16 e c
example : tests check_0d324779ffc9_16 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《辽宁省电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d68dc13d027d
原文节选
第十四条（节选）　鼓励电梯制造单位自主创新和科技进步,提升企业科技研发和维护保养服务能力,推动电梯制造单位由制造型企业向创新型、服务型企业转型,引导电梯维护保养单位连锁化、规模化发展。
鼓励事项
-/
def check_e5f1bc90fe6c_14 : Rule := ⟨.encourage, "", none, "电梯制造单位自主创新和科技进步,提升企业科技研发和维护保养服务能力,推动电梯制造单位由制造型企业向创新型、服务型企业转型,引导电梯维护保养单位连锁化、规模化发展"⟩
theorem rule_e5f1bc90fe6c_14 (e : Evidence) (c : Claim) :
    review check_e5f1bc90fe6c_14 e c = .matchesText ↔ applies check_e5f1bc90fe6c_14 e c :=
  matches_iff check_e5f1bc90fe6c_14 e c
example : tests check_e5f1bc90fe6c_14 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《辽宁省知识产权保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c8b2017c58f7702741ac
原文节选
第三十四条（节选）　鼓励人民调解组织、行业协会以及其他社会组织建立知识产权纠纷调解机制。
鼓励事项
-/
def check_250f920bf3a6_34 : Rule := ⟨.encourage, "", none, "人民调解组织、行业协会以及其他社会组织建立知识产权纠纷调解机制"⟩
theorem rule_250f920bf3a6_34 (e : Evidence) (c : Claim) :
    review check_250f920bf3a6_34 e c = .matchesText ↔ applies check_250f920bf3a6_34 e c :=
  matches_iff check_250f920bf3a6_34 e c
example : tests check_250f920bf3a6_34 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《辽宁省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0981fcf02039
原文节选
第三十二条（节选）　鼓励金融机构按照国家有关规定对守信主体在融资授信、利率费率、还款方式等方面给予优惠或者便利；
鼓励事项
-/
def check_3605e77d032a_32 : Rule := ⟨.encourage, "", none, "金融机构按照国家有关规定对守信主体在融资授信、利率费率、还款方式等方面给予优惠或者便利"⟩
theorem rule_3605e77d032a_32 (e : Evidence) (c : Claim) :
    review check_3605e77d032a_32 e c = .matchesText ↔ applies check_3605e77d032a_32 e c :=
  matches_iff check_3605e77d032a_32 e c
example : tests check_3605e77d032a_32 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《辽宁省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0981fcf02039
原文节选
第四十一条（节选）　鼓励有关部门和单位与市场信用信息采集单位在社会信用信息归集、采集、共享、大数据分析、风险预警、失信案例核查、失信行为跟踪监测等方面开展合作。
鼓励事项
-/
def check_3605e77d032a_41 : Rule := ⟨.encourage, "", none, "有关部门和单位与市场信用信息采集单位在社会信用信息归集、采集、共享、大数据分析、风险预警、失信案例核查、失信行为跟踪监测等方面开展合作"⟩
theorem rule_3605e77d032a_41 (e : Evidence) (c : Claim) :
    review check_3605e77d032a_41 e c = .matchesText ↔ applies check_3605e77d032a_41 e c :=
  matches_iff check_3605e77d032a_41 e c
example : tests check_3605e77d032a_41 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《辽宁省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b34c496217f81
原文节选
第十条（节选）　支持在文化、旅游、体育等活动中开展禁毒宣传教育。
支持事项
-/
def check_cb6b65fc9be5_10 : Rule := ⟨.support, "", none, "在文化、旅游、体育等活动中开展禁毒宣传教育"⟩
theorem rule_cb6b65fc9be5_10 (e : Evidence) (c : Claim) :
    review check_cb6b65fc9be5_10 e c = .matchesText ↔ applies check_cb6b65fc9be5_10 e c :=
  matches_iff check_cb6b65fc9be5_10 e c
example : tests check_cb6b65fc9be5_10 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《辽宁省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a75d40b96787f
原文节选
第十二条（节选）　鼓励新经济组织、新社会组织、新就业群体中的科学技术工作者加入科协组织。
鼓励事项
-/
def check_a273af02f0cb_12 : Rule := ⟨.encourage, "", none, "新经济组织、新社会组织、新就业群体中的科学技术工作者加入科协组织"⟩
theorem rule_a273af02f0cb_12 (e : Evidence) (c : Claim) :
    review check_a273af02f0cb_12 e c = .matchesText ↔ applies check_a273af02f0cb_12 e c :=
  matches_iff check_a273af02f0cb_12 e c
example : tests check_a273af02f0cb_12 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《辽宁省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a75d40b96787f
原文节选
第二十六条（节选）　鼓励和支持主要从事科学技术普及工作的科学技术工作者按规定申报科学传播专业职称评价。
鼓励与支持事项
-/
def check_a273af02f0cb_26 : Rule := ⟨.both, "", none, "主要从事科学技术普及工作的科学技术工作者按规定申报科学传播专业职称评价"⟩
theorem rule_a273af02f0cb_26 (e : Evidence) (c : Claim) :
    review check_a273af02f0cb_26 e c = .matchesText ↔ applies check_a273af02f0cb_26 e c :=
  matches_iff check_a273af02f0cb_26 e c
example : tests check_a273af02f0cb_26 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《辽宁省科技创新条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c71c017c305e58c92b98
原文节选
第八条（节选）　支持企业及其他社会组织通过设立基金、捐赠等方式投入基础研究和应用基础研究。
支持事项
-/
def check_7cb127f765c1_8 : Rule := ⟨.support, "", none, "企业及其他社会组织通过设立基金、捐赠等方式投入基础研究和应用基础研究"⟩
theorem rule_7cb127f765c1_8 (e : Evidence) (c : Claim) :
    review check_7cb127f765c1_8 e c = .matchesText ↔ applies check_7cb127f765c1_8 e c :=
  matches_iff check_7cb127f765c1_8 e c
example : tests check_7cb127f765c1_8 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《辽宁省科技创新条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c71c017c305e58c92b98
原文节选
第十二条（节选）　鼓励企业与高等院校、科研机构、社会组织共建技术创新中心、工程研究中心、产业技术创新研究院、企业技术中心、制造业创新中心以及院士专家工作站、博士后创新实践基地、博士科研工作站等科技创新平台。
鼓励事项
-/
def check_7cb127f765c1_12 : Rule := ⟨.encourage, "", none, "企业与高等院校、科研机构、社会组织共建技术创新中心、工程研究中心、产业技术创新研究院、企业技术中心、制造业创新中心以及院士专家工作站、博士后创新实践基地、博士科研工作站等科技创新平台"⟩
theorem rule_7cb127f765c1_12 (e : Evidence) (c : Claim) :
    review check_7cb127f765c1_12 e c = .matchesText ↔ applies check_7cb127f765c1_12 e c :=
  matches_iff check_7cb127f765c1_12 e c
example : tests check_7cb127f765c1_12 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《辽宁省科技创新条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c71c017c305e58c92b98
原文节选
第十三条（节选）　鼓励国际科技组织、跨国企业研发中心以及全球知名高校、科研机构和科技服务机构在本省落户或者设立分支机构。
鼓励事项
-/
def check_7cb127f765c1_13 : Rule := ⟨.encourage, "", none, "国际科技组织、跨国企业研发中心以及全球知名高校、科研机构和科技服务机构在本省落户或者设立分支机构"⟩
theorem rule_7cb127f765c1_13 (e : Evidence) (c : Claim) :
    review check_7cb127f765c1_13 e c = .matchesText ↔ applies check_7cb127f765c1_13 e c :=
  matches_iff check_7cb127f765c1_13 e c
example : tests check_7cb127f765c1_13 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《辽宁省科技创新条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c71c017c305e58c92b98
原文节选
第十八条（节选）　鼓励企业、高等院校、科研机构和其他社会组织牵头或者参与国际标准、国家标准、行业标准、地方标准和团体标准的起草和修订。
鼓励事项
-/
def check_7cb127f765c1_18 : Rule := ⟨.encourage, "", none, "企业、高等院校、科研机构和其他社会组织牵头或者参与国际标准、国家标准、行业标准、地方标准和团体标准的起草和修订"⟩
theorem rule_7cb127f765c1_18 (e : Evidence) (c : Claim) :
    review check_7cb127f765c1_18 e c = .matchesText ↔ applies check_7cb127f765c1_18 e c :=
  matches_iff check_7cb127f765c1_18 e c
example : tests check_7cb127f765c1_18 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《辽宁省科技创新条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c71c017c305e58c92b98
原文节选
第五十一条（节选）　支持符合条件的科技型企业通过上市挂牌、发行债券、并购重组、再融资等方式进行融资。
支持事项
-/
def check_7cb127f765c1_51 : Rule := ⟨.support, "", some "符合条件的", "科技型企业通过上市挂牌、发行债券、并购重组、再融资等方式进行融资"⟩
theorem rule_7cb127f765c1_51 (e : Evidence) (c : Claim) :
    review check_7cb127f765c1_51 e c = .matchesText ↔ applies check_7cb127f765c1_51 e c :=
  matches_iff check_7cb127f765c1_51 e c
example : tests check_7cb127f765c1_51 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《辽宁省科技创新条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c71c017c305e58c92b98
原文节选
第五十二条（节选）　鼓励创业投资、风险投资以及天使投资等机构为科技型企业提供多元化金融服务。
鼓励事项
-/
def check_7cb127f765c1_52 : Rule := ⟨.encourage, "", none, "创业投资、风险投资以及天使投资等机构为科技型企业提供多元化金融服务"⟩
theorem rule_7cb127f765c1_52 (e : Evidence) (c : Claim) :
    review check_7cb127f765c1_52 e c = .matchesText ↔ applies check_7cb127f765c1_52 e c :=
  matches_iff check_7cb127f765c1_52 e c
example : tests check_7cb127f765c1_52 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《辽宁省科技创新条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c71c017c305e58c92b98
原文节选
第五十四条（节选）　鼓励老旧商业设施、闲置楼宇、存量工业房产转型为创新创业载体。
鼓励事项
-/
def check_7cb127f765c1_54 : Rule := ⟨.encourage, "", none, "老旧商业设施、闲置楼宇、存量工业房产转型为创新创业载体"⟩
theorem rule_7cb127f765c1_54 (e : Evidence) (c : Claim) :
    review check_7cb127f765c1_54 e c = .matchesText ↔ applies check_7cb127f765c1_54 e c :=
  matches_iff check_7cb127f765c1_54 e c
example : tests check_7cb127f765c1_54 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《辽宁省突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017202f8bea633a6
原文节选
第七条（节选）　鼓励公民、法人和其他组织依法进行捐赠和援助。
鼓励事项
-/
def check_d8ce8b1f2201_7 : Rule := ⟨.encourage, "", none, "公民、法人和其他组织依法进行捐赠和援助"⟩
theorem rule_d8ce8b1f2201_7 (e : Evidence) (c : Claim) :
    review check_d8ce8b1f2201_7 e c = .matchesText ↔ applies check_d8ce8b1f2201_7 e c :=
  matches_iff check_d8ce8b1f2201_7 e c
example : tests check_d8ce8b1f2201_7 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《辽宁省绿色建筑条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016882fd155918e3
原文节选
第二十四条（节选）　鼓励采用合同能源管理等模式对既有民用建筑按照绿色建筑标准进行改造。
鼓励事项
-/
def check_bed2fa4b6c06_24 : Rule := ⟨.encourage, "", none, "采用合同能源管理等模式对既有民用建筑按照绿色建筑标准进行改造"⟩
theorem rule_bed2fa4b6c06_24 (e : Evidence) (c : Claim) :
    review check_bed2fa4b6c06_24 e c = .matchesText ↔ applies check_bed2fa4b6c06_24 e c :=
  matches_iff check_bed2fa4b6c06_24 e c
example : tests check_bed2fa4b6c06_24 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《辽宁省绿色建筑条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016882fd155918e3
原文节选
第二十六条（节选）　鼓励城市相邻地块地下空间互连互通。
鼓励事项
-/
def check_bed2fa4b6c06_26 : Rule := ⟨.encourage, "", none, "城市相邻地块地下空间互连互通"⟩
theorem rule_bed2fa4b6c06_26 (e : Evidence) (c : Claim) :
    review check_bed2fa4b6c06_26 e c = .matchesText ↔ applies check_bed2fa4b6c06_26 e c :=
  matches_iff check_bed2fa4b6c06_26 e c
example : tests check_bed2fa4b6c06_26 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《辽宁省绿色建筑条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016882fd155918e3
原文节选
第二十八条（节选）　鼓励绿色建筑技术的持有者和相关产品的生产者自愿申请绿色建筑技术与产品的认定与推广。
鼓励事项
-/
def check_bed2fa4b6c06_28 : Rule := ⟨.encourage, "", none, "绿色建筑技术的持有者和相关产品的生产者自愿申请绿色建筑技术与产品的认定与推广"⟩
theorem rule_bed2fa4b6c06_28 (e : Evidence) (c : Claim) :
    review check_bed2fa4b6c06_28 e c = .matchesText ↔ applies check_bed2fa4b6c06_28 e c :=
  matches_iff check_bed2fa4b6c06_28 e c
example : tests check_bed2fa4b6c06_28 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《辽宁省绿色建筑条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016882fd155918e3
原文节选
第二十九条（节选）　鼓励绿色建筑采用装配式、超低能耗建筑等技术要求进行建设。
鼓励事项
-/
def check_bed2fa4b6c06_29 : Rule := ⟨.encourage, "", none, "绿色建筑采用装配式、超低能耗建筑等技术要求进行建设"⟩
theorem rule_bed2fa4b6c06_29 (e : Evidence) (c : Claim) :
    review check_bed2fa4b6c06_29 e c = .matchesText ↔ applies check_bed2fa4b6c06_29 e c :=
  matches_iff check_bed2fa4b6c06_29 e c
example : tests check_bed2fa4b6c06_29 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《辽宁省绿色建筑条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016882fd155918e3
原文节选
第三十二条（节选）　鼓励和支持民用建筑在勘察、设计、施工和运营管理中推广应用建筑信息模型技术。
鼓励与支持事项
-/
def check_bed2fa4b6c06_32 : Rule := ⟨.both, "", none, "民用建筑在勘察、设计、施工和运营管理中推广应用建筑信息模型技术"⟩
theorem rule_bed2fa4b6c06_32 (e : Evidence) (c : Claim) :
    review check_bed2fa4b6c06_32 e c = .matchesText ↔ applies check_bed2fa4b6c06_32 e c :=
  matches_iff check_bed2fa4b6c06_32 e c
example : tests check_bed2fa4b6c06_32 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《辽宁省绿色建筑条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016882fd155918e3
原文节选
第三十七条（节选）　鼓励国家机关、学校、医院、大型商场等单位安装分布式光伏发电系统。
鼓励事项
-/
def check_bed2fa4b6c06_37 : Rule := ⟨.encourage, "", none, "国家机关、学校、医院、大型商场等单位安装分布式光伏发电系统"⟩
theorem rule_bed2fa4b6c06_37 (e : Evidence) (c : Claim) :
    review check_bed2fa4b6c06_37 e c = .matchesText ↔ applies check_bed2fa4b6c06_37 e c :=
  matches_iff check_bed2fa4b6c06_37 e c
example : tests check_bed2fa4b6c06_37 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《辽宁省绿色建筑条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016882fd155918e3
原文节选
第三十八条（节选）　鼓励利用建筑的外立面、结构层、屋面进行立体绿化。
鼓励事项
-/
def check_bed2fa4b6c06_38 : Rule := ⟨.encourage, "", none, "利用建筑的外立面、结构层、屋面进行立体绿化"⟩
theorem rule_bed2fa4b6c06_38 (e : Evidence) (c : Claim) :
    review check_bed2fa4b6c06_38 e c = .matchesText ↔ applies check_bed2fa4b6c06_38 e c :=
  matches_iff check_bed2fa4b6c06_38 e c
example : tests check_bed2fa4b6c06_38 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《辽宁省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5d4d80176d6795d1c01f7
原文节选
第三十四条（节选）　支持开展面向养老机构的远程医疗服务。
支持事项
-/
def check_02b3454c6206_34 : Rule := ⟨.support, "", none, "开展面向养老机构的远程医疗服务"⟩
theorem rule_02b3454c6206_34 (e : Evidence) (c : Claim) :
    review check_02b3454c6206_34 e c = .matchesText ↔ applies check_02b3454c6206_34 e c :=
  matches_iff check_02b3454c6206_34 e c
example : tests check_02b3454c6206_34 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《辽宁省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5d4d80176d6795d1c01f7
原文节选
第四十四条（节选）　支持老年人人数较多的社区和村建设互助性养老服务设施。
支持事项
-/
def check_02b3454c6206_44 : Rule := ⟨.support, "", none, "老年人人数较多的社区和村建设互助性养老服务设施"⟩
theorem rule_02b3454c6206_44 (e : Evidence) (c : Claim) :
    review check_02b3454c6206_44 e c = .matchesText ↔ applies check_02b3454c6206_44 e c :=
  matches_iff check_02b3454c6206_44 e c
example : tests check_02b3454c6206_44 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《辽宁省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5d4d80176d6795d1c01f7
原文节选
第四十八条（节选）　鼓励老年人依法从事优良传统教育、传授文化科技知识、调解民间纠纷、科技开发应用、咨询服务、生产经营、社会公益等活动。
鼓励事项
-/
def check_02b3454c6206_48 : Rule := ⟨.encourage, "", none, "老年人依法从事优良传统教育、传授文化科技知识、调解民间纠纷、科技开发应用、咨询服务、生产经营、社会公益等活动"⟩
theorem rule_02b3454c6206_48 (e : Evidence) (c : Claim) :
    review check_02b3454c6206_48 e c = .matchesText ↔ applies check_02b3454c6206_48 e c :=
  matches_iff check_02b3454c6206_48 e c
example : tests check_02b3454c6206_48 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《辽宁省职业教育条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a75f548450eef
原文节选
第八条（节选）　鼓励应用型本科学校举办职业技术学院或者开设职业技术专业。
鼓励事项
-/
def check_b0b24fbeb586_8 : Rule := ⟨.encourage, "", none, "应用型本科学校举办职业技术学院或者开设职业技术专业"⟩
theorem rule_b0b24fbeb586_8 (e : Evidence) (c : Claim) :
    review check_b0b24fbeb586_8 e c = .matchesText ↔ applies check_b0b24fbeb586_8 e c :=
  matches_iff check_b0b24fbeb586_8 e c
example : tests check_b0b24fbeb586_8 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《辽宁省职业教育条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a75f548450eef
原文节选
第二十七条（节选）　鼓励职业学校聘请技能大师、劳动模范、能工巧匠、非物质文化遗产代表性传承人等高技能人才担任专职或者兼职教师、设立工作室。
鼓励事项
-/
def check_b0b24fbeb586_27 : Rule := ⟨.encourage, "", none, "职业学校聘请技能大师、劳动模范、能工巧匠、非物质文化遗产代表性传承人等高技能人才担任专职或者兼职教师、设立工作室"⟩
theorem rule_b0b24fbeb586_27 (e : Evidence) (c : Claim) :
    review check_b0b24fbeb586_27 e c = .matchesText ↔ applies check_b0b24fbeb586_27 e c :=
  matches_iff check_b0b24fbeb586_27 e c
example : tests check_b0b24fbeb586_27 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《辽宁省职业教育条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a75f548450eef
原文节选
第三十六条（节选）　支持符合条件的中等职业学校在培养周期长、技能要求高的专业领域与高等职业学校联合开展贯通招生和长学制培养；
支持事项
-/
def check_b0b24fbeb586_36 : Rule := ⟨.support, "", some "符合条件的", "中等职业学校在培养周期长、技能要求高的专业领域与高等职业学校联合开展贯通招生和长学制培养"⟩
theorem rule_b0b24fbeb586_36 (e : Evidence) (c : Claim) :
    review check_b0b24fbeb586_36 e c = .matchesText ↔ applies check_b0b24fbeb586_36 e c :=
  matches_iff check_b0b24fbeb586_36 e c
example : tests check_b0b24fbeb586_36 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《辽宁省黑土地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181922891870192660718095757
原文节选
第二十二条（节选）　鼓励农业投入品生产者使用易资源化利用、易处置的包装物。
鼓励事项
-/
def check_84b33b841b09_22 : Rule := ⟨.encourage, "", none, "农业投入品生产者使用易资源化利用、易处置的包装物"⟩
theorem rule_84b33b841b09_22 (e : Evidence) (c : Claim) :
    review check_84b33b841b09_22 e c = .matchesText ↔ applies check_84b33b841b09_22 e c :=
  matches_iff check_84b33b841b09_22 e c
example : tests check_84b33b841b09_22 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
