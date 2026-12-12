import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《徐州市人民代表大会常务委员会执法检查办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3a5ef22b1
原文节选
第二十二条（节选）　新闻媒体应当及时宣传报道执法检查活动。
及时办理
-/
def check_a9f430f5395c_22 : Rule := ⟨.time, "新闻媒体", "及时", "宣传报道执法检查活动"⟩
theorem rule_a9f430f5395c_22 (e : Evidence) :
    review check_a9f430f5395c_22 e = .complete ↔ fulfilled check_a9f430f5395c_22 e :=
  complete_iff check_a9f430f5395c_22 e
example : tests check_a9f430f5395c_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《徐州市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c3f74a881275
原文节选
第二十三条（节选）　业主大会会议依法表决的结果应当及时向全体业主公示。
及时办理
-/
def check_80715d826da0_23 : Rule := ⟨.time, "业主大会会议依法表决的结果", "及时", "向全体业主公示"⟩
theorem rule_80715d826da0_23 (e : Evidence) :
    review check_80715d826da0_23 e = .complete ↔ fulfilled check_80715d826da0_23 e :=
  complete_iff check_80715d826da0_23 e
example : tests check_80715d826da0_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《徐州市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c3f74a881275
原文节选
第三十二条（节选）　业主委员会任期届满九十日前，应当书面告知物业所在地街道办事处（镇人民政府）、社区居（村）民委员会。
书面方式
-/
def check_80715d826da0_32 : Rule := ⟨.written, "业主委员会任期届满九十日前，", "书面", "告知物业所在地街道办事处（镇人民政府）、社区居（村）民委员会"⟩
theorem rule_80715d826da0_32 (e : Evidence) :
    review check_80715d826da0_32 e = .complete ↔ fulfilled check_80715d826da0_32 e :=
  complete_iff check_80715d826da0_32 e
example : tests check_80715d826da0_32 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《徐州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a900186580042cd67e9
原文节选
第十三条（节选）　公安部门应当定期将养犬登记事项在养犬人所在的社区公示。
周期办理
-/
def check_eec5fca10179_13 : Rule := ⟨.period, "公安部门", "定期", "将养犬登记事项在养犬人所在的社区公示"⟩
theorem rule_eec5fca10179_13 (e : Evidence) :
    review check_eec5fca10179_13 e = .complete ↔ fulfilled check_eec5fca10179_13 e :=
  complete_iff check_eec5fca10179_13 e
example : tests check_eec5fca10179_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《徐州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a900186580042cd67e9
原文节选
第二十三条（节选）　犬只伤害他人的，养犬人应当立即将受害人送医疗卫生机构诊治，
立即办理
-/
def check_eec5fca10179_23 : Rule := ⟨.time, "犬只伤害他人的，养犬人", "立即", "将受害人送医疗卫生机构诊治"⟩
theorem rule_eec5fca10179_23 (e : Evidence) :
    review check_eec5fca10179_23 e = .complete ↔ fulfilled check_eec5fca10179_23 e :=
  complete_iff check_eec5fca10179_23 e
example : tests check_eec5fca10179_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《徐州市农村公路保护条例》
https://flk.npc.gov.cn/detail?id=ff808181865494e9018657fe68483d72
原文节选
第五条（节选）　镇人民政府每年应当按照有关规定安排相应的资金，
依指定依据办理
-/
def check_80198ae73d36_5 : Rule := ⟨.basis, "镇人民政府每年", "按照有关规定", "安排相应的资金"⟩
theorem rule_80198ae73d36_5 (e : Evidence) :
    review check_80198ae73d36_5 e = .complete ↔ fulfilled check_80198ae73d36_5 e :=
  complete_iff check_80198ae73d36_5 e
example : tests check_80198ae73d36_5 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《徐州市农村公路保护条例》
https://flk.npc.gov.cn/detail?id=ff808181865494e9018657fe68483d72
原文节选
第十八条（节选）　因交通事故造成农村公路损毁的，公安机关交通管理部门在处理交通事故时，应当及时告知并协助有关交通运输主管部门或者镇人民政府对路产损毁赔偿依法进行处理。
及时办理
-/
def check_80198ae73d36_18 : Rule := ⟨.time, "因交通事故造成农村公路损毁的，公安机关交通管理部门在处理交通事故时，", "及时", "告知并协助有关交通运输主管部门或者镇人民政府对路产损毁赔偿依法进行处理"⟩
theorem rule_80198ae73d36_18 (e : Evidence) :
    review check_80198ae73d36_18 e = .complete ↔ fulfilled check_80198ae73d36_18 e :=
  complete_iff check_80198ae73d36_18 e
example : tests check_80198ae73d36_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《徐州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61aee0f55cc3
原文节选
第七十条（节选）　常务委员会应当定期对地方性法规进行清理，
周期办理
-/
def check_c2deb917b3d7_70 : Rule := ⟨.period, "常务委员会", "定期", "对地方性法规进行清理"⟩
theorem rule_c2deb917b3d7_70 (e : Evidence) :
    review check_c2deb917b3d7_70 e = .complete ↔ fulfilled check_c2deb917b3d7_70 e :=
  complete_iff check_c2deb917b3d7_70 e
example : tests check_c2deb917b3d7_70 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《徐州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967bb8a3801b6a
原文节选
第二十四条（节选）　县（市、区）人民政府应当定期核查历史建筑的权属、管理以及使用情况，
周期办理
-/
def check_ce53811ab09c_24 : Rule := ⟨.period, "县（市、区）人民政府", "定期", "核查历史建筑的权属、管理以及使用情况"⟩
theorem rule_ce53811ab09c_24 (e : Evidence) :
    review check_ce53811ab09c_24 e = .complete ↔ fulfilled check_ce53811ab09c_24 e :=
  complete_iff check_ce53811ab09c_24 e
example : tests check_ce53811ab09c_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《徐州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967bb8a3801b6a
原文节选
第四十六条（节选）　市住房和城乡建设部门应当会同市消防救援机构编制防火安全保障方案的技术指引。
会同办理
-/
def check_ce53811ab09c_46 : Rule := ⟨.joint, "市住房和城乡建设部门", "会同市消防救援机构", "编制防火安全保障方案的技术指引"⟩
theorem rule_ce53811ab09c_46 (e : Evidence) :
    review check_ce53811ab09c_46 e = .complete ↔ fulfilled check_ce53811ab09c_46 e :=
  complete_iff check_ce53811ab09c_46 e
example : tests check_ce53811ab09c_46 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《徐州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967bb8a3801b6a
原文节选
第五十四条（节选）　市、县（市）人民政府应当按照国家和省有关规定开展历史文化名城保护工作自评估，
依指定依据办理
-/
def check_ce53811ab09c_54 : Rule := ⟨.basis, "市、县（市）人民政府", "按照国家和省有关规定", "开展历史文化名城保护工作自评估"⟩
theorem rule_ce53811ab09c_54 (e : Evidence) :
    review check_ce53811ab09c_54 e = .complete ↔ fulfilled check_ce53811ab09c_54 e :=
  complete_iff check_ce53811ab09c_54 e
example : tests check_ce53811ab09c_54 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《徐州市地下水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08074594d0f96
原文节选
第十七条（节选）　井内出现砂、水浑、水位大幅度下降或者发生井台断裂塌陷等异常情况时，取用地下水的单位和个人应当立即停止取水，
立即办理
-/
def check_72edbd6f5322_17 : Rule := ⟨.time, "井内出现砂、水浑、水位大幅度下降或者发生井台断裂塌陷等异常情况时，取用地下水的单位和个人", "立即", "停止取水"⟩
theorem rule_72edbd6f5322_17 (e : Evidence) :
    review check_72edbd6f5322_17 e = .complete ↔ fulfilled check_72edbd6f5322_17 e :=
  complete_iff check_72edbd6f5322_17 e
example : tests check_72edbd6f5322_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《徐州市城乡供水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c85a3d093d
原文节选
第二十一条（节选）　发现水质不符合标准的，应当及时采取应急措施，
及时办理
-/
def check_150bbff7aa16_21 : Rule := ⟨.time, "发现水质不符合标准的，", "及时", "采取应急措施"⟩
theorem rule_150bbff7aa16_21 (e : Evidence) :
    review check_150bbff7aa16_21 e = .complete ↔ fulfilled check_150bbff7aa16_21 e :=
  complete_iff check_150bbff7aa16_21 e
example : tests check_150bbff7aa16_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《徐州市城乡网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017efc2e3f3234d1
原文节选
第五条（节选）　网格的划分和调整情况应当及时报市网格化机构备案。
及时办理
-/
def check_82a0736ffbda_5 : Rule := ⟨.time, "网格的划分和调整情况", "及时", "报市网格化机构备案"⟩
theorem rule_82a0736ffbda_5 (e : Evidence) :
    review check_82a0736ffbda_5 e = .complete ↔ fulfilled check_82a0736ffbda_5 e :=
  complete_iff check_82a0736ffbda_5 e
example : tests check_82a0736ffbda_5 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《徐州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b73208ebe78d8
原文节选
第七条（节选）　自然资源和规划主管部门或者其他有关部门对举报或者控告，应当及时受理并组织核查、处理。
及时办理
-/
def check_759c76a728db_7 : Rule := ⟨.time, "自然资源和规划主管部门或者其他有关部门对举报或者控告，", "及时", "受理并组织核查、处理"⟩
theorem rule_759c76a728db_7 (e : Evidence) :
    review check_759c76a728db_7 e = .complete ↔ fulfilled check_759c76a728db_7 e :=
  complete_iff check_759c76a728db_7 e
example : tests check_759c76a728db_7 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《徐州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b73208ebe78d8
原文节选
第四十三条（节选）　自然资源和规划主管部门应当及时将规划许可的信息告知有关单位。
及时办理
-/
def check_759c76a728db_43 : Rule := ⟨.time, "自然资源和规划主管部门", "及时", "将规划许可的信息告知有关单位"⟩
theorem rule_759c76a728db_43 (e : Evidence) :
    review check_759c76a728db_43 e = .complete ↔ fulfilled check_759c76a728db_43 e :=
  complete_iff check_759c76a728db_43 e
example : tests check_759c76a728db_43 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《徐州市城市地下空间开发利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc4562b9320d8
原文节选
第十条（节选）　编制城市地下空间开发利用专项规划时，自然资源和规划主管部门应当会同相关部门开展城市地下空间开发利用状况调查，
会同办理
-/
def check_54790fd5b64a_10 : Rule := ⟨.joint, "编制城市地下空间开发利用专项规划时，自然资源和规划主管部门", "会同相关部门", "开展城市地下空间开发利用状况调查"⟩
theorem rule_54790fd5b64a_10 (e : Evidence) :
    review check_54790fd5b64a_10 e = .complete ↔ fulfilled check_54790fd5b64a_10 e :=
  complete_iff check_54790fd5b64a_10 e
example : tests check_54790fd5b64a_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《徐州市城市地下空间开发利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc4562b9320d8
原文节选
第三十五条（节选）　地下空间建设项目施工过程中，建设单位发现有未查明的地下管线或者因施工造成地下管线损坏的，应当及时消除安全隐患，
及时办理
-/
def check_54790fd5b64a_35 : Rule := ⟨.time, "地下空间建设项目施工过程中，建设单位发现有未查明的地下管线或者因施工造成地下管线损坏的，", "及时", "消除安全隐患"⟩
theorem rule_54790fd5b64a_35 (e : Evidence) :
    review check_54790fd5b64a_35 e = .complete ↔ fulfilled check_54790fd5b64a_35 e :=
  complete_iff check_54790fd5b64a_35 e
example : tests check_54790fd5b64a_35 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《徐州市城市地下空间开发利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc4562b9320d8
原文节选
第三十八条（节选）　地下空间建设工程完工后，建设单位应当及时组织竣工验收，
及时办理
-/
def check_54790fd5b64a_38 : Rule := ⟨.time, "地下空间建设工程完工后，建设单位", "及时", "组织竣工验收"⟩
theorem rule_54790fd5b64a_38 (e : Evidence) :
    review check_54790fd5b64a_38 e = .complete ↔ fulfilled check_54790fd5b64a_38 e :=
  complete_iff check_54790fd5b64a_38 e
example : tests check_54790fd5b64a_38 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《徐州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cacbf30b37
原文节选
第十七条（节选）　停工场地应当及时整理并作必要的覆盖；
及时办理
-/
def check_17f102269b67_17 : Rule := ⟨.time, "停工场地", "及时", "整理并作必要的覆盖"⟩
theorem rule_17f102269b67_17 (e : Evidence) :
    review check_17f102269b67_17 e = .complete ↔ fulfilled check_17f102269b67_17 e :=
  complete_iff check_17f102269b67_17 e
example : tests check_17f102269b67_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《徐州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6ef931600a92
原文节选
第四十条（节选）　园林绿化主管部门应当会同相关部门建立工作协调机制，
会同办理
-/
def check_8d4a2f4ec2d1_40 : Rule := ⟨.joint, "园林绿化主管部门", "会同相关部门", "建立工作协调机制"⟩
theorem rule_8d4a2f4ec2d1_40 (e : Evidence) :
    review check_8d4a2f4ec2d1_40 e = .complete ↔ fulfilled check_8d4a2f4ec2d1_40 e :=
  complete_iff check_8d4a2f4ec2d1_40 e
example : tests check_8d4a2f4ec2d1_40 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《徐州市堤坝管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017efc4b3e12741a
原文节选
第七条（节选）　对已毁坏、未达到设计洪水标准或者有严重质量缺陷的堤坝，应当及时组织有关单位采取除险加固措施，
及时办理
-/
def check_84b1cc281337_7 : Rule := ⟨.time, "对已毁坏、未达到设计洪水标准或者有严重质量缺陷的堤坝，", "及时", "组织有关单位采取除险加固措施"⟩
theorem rule_84b1cc281337_7 (e : Evidence) :
    review check_84b1cc281337_7 e = .complete ↔ fulfilled check_84b1cc281337_7 e :=
  complete_iff check_84b1cc281337_7 e
example : tests check_84b1cc281337_7 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《徐州市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941a88c6e9731f
原文节选
第十五条（节选）　危险物品的生产、储存、装卸单位以及矿山、金属冶炼单位，应当按照国家有关规定配备相关专业的注册安全工程师从事安全生产管理工作。
依指定依据办理
-/
def check_5de143724a26_15 : Rule := ⟨.basis, "危险物品的生产、储存、装卸单位以及矿山、金属冶炼单位，", "按照国家有关规定", "配备相关专业的注册安全工程师从事安全生产管理工作"⟩
theorem rule_5de143724a26_15 (e : Evidence) :
    review check_5de143724a26_15 e = .complete ↔ fulfilled check_5de143724a26_15 e :=
  complete_iff check_5de143724a26_15 e
example : tests check_5de143724a26_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《徐州市快递条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a250a775b1541
原文节选
第十八条（节选）　市邮政管理部门应当按照国家和省有关规定制定智能信包箱设置、管理和使用规范。
依指定依据办理
-/
def check_6d93102ff9e3_18 : Rule := ⟨.basis, "市邮政管理部门", "按照国家和省有关规定", "制定智能信包箱设置、管理和使用规范"⟩
theorem rule_6d93102ff9e3_18 (e : Evidence) :
    review check_6d93102ff9e3_18 e = .complete ↔ fulfilled check_6d93102ff9e3_18 e :=
  complete_iff check_6d93102ff9e3_18 e
example : tests check_6d93102ff9e3_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《徐州市快递条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a250a775b1541
原文节选
第三十九条（节选）　经营快递业务的企业应当按照国家和省有关规定建立突发事件应急机制，
依指定依据办理
-/
def check_6d93102ff9e3_39 : Rule := ⟨.basis, "经营快递业务的企业", "按照国家和省有关规定", "建立突发事件应急机制"⟩
theorem rule_6d93102ff9e3_39 (e : Evidence) :
    review check_6d93102ff9e3_39 e = .complete ↔ fulfilled check_6d93102ff9e3_39 e :=
  complete_iff check_6d93102ff9e3_39 e
example : tests check_6d93102ff9e3_39 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《徐州市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168ac1f6b4b0a34
原文节选
第三十四条（节选）　县（市）、区房屋安全行政主管部门在接到房屋安全鉴定单位向其备案的危险房屋鉴定报告后，应当及时向房屋使用安全责任人发出限期治理通知书，
及时办理
-/
def check_63d14417e4a3_34 : Rule := ⟨.time, "县（市）、区房屋安全行政主管部门在接到房屋安全鉴定单位向其备案的危险房屋鉴定报告后，", "及时", "向房屋使用安全责任人发出限期治理通知书"⟩
theorem rule_63d14417e4a3_34 (e : Evidence) :
    review check_63d14417e4a3_34 e = .complete ↔ fulfilled check_63d14417e4a3_34 e :=
  complete_iff check_63d14417e4a3_34 e
example : tests check_63d14417e4a3_34 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《徐州市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168ac1f6b4b0a34
原文节选
第三十六条（节选）　危险房屋危及公共安全，房屋使用安全责任人拒绝、怠于采取有效治理措施的，县（市）、区房屋安全行政主管部门应当立即提请本级人民政府按照房屋使用安全应急预案，
立即办理
-/
def check_63d14417e4a3_36 : Rule := ⟨.time, "危险房屋危及公共安全，房屋使用安全责任人拒绝、怠于采取有效治理措施的，县（市）、区房屋安全行政主管部门", "立即", "提请本级人民政府按照房屋使用安全应急预案"⟩
theorem rule_63d14417e4a3_36 (e : Evidence) :
    review check_63d14417e4a3_36 e = .complete ↔ fulfilled check_63d14417e4a3_36 e :=
  complete_iff check_63d14417e4a3_36 e
example : tests check_63d14417e4a3_36 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《徐州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0807098530f5c
原文节选
第六条（节选）　镇人民政府、街道办事处应当按照法律法规规定做好本辖区内扬尘污染防治工作。
依指定依据办理
-/
def check_daf7360b461e_6 : Rule := ⟨.basis, "镇人民政府、街道办事处", "按照法律法规规定", "做好本辖区内扬尘污染防治工作"⟩
theorem rule_daf7360b461e_6 (e : Evidence) :
    review check_daf7360b461e_6 e = .complete ↔ fulfilled check_daf7360b461e_6 e :=
  complete_iff check_daf7360b461e_6 e
example : tests check_daf7360b461e_6 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《徐州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0807098530f5c
原文节选
第三十二条（节选）　发生重污染天气的，市、县（市、区）人民政府应当及时启动应对预案，
及时办理
-/
def check_daf7360b461e_32 : Rule := ⟨.time, "发生重污染天气的，市、县（市、区）人民政府", "及时", "启动应对预案"⟩
theorem rule_daf7360b461e_32 (e : Evidence) :
    review check_daf7360b461e_32 e = .complete ↔ fulfilled check_daf7360b461e_32 e :=
  complete_iff check_daf7360b461e_32 e
example : tests check_daf7360b461e_32 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《徐州市数据条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db85ef4be779a
原文节选
第二十三条（节选）　市人民政府应当按照国家和省有关规定建立健全公共数据资源授权运营机制，
依指定依据办理
-/
def check_bbd1aecc70a7_23 : Rule := ⟨.basis, "市人民政府", "按照国家和省有关规定", "建立健全公共数据资源授权运营机制"⟩
theorem rule_bbd1aecc70a7_23 (e : Evidence) :
    review check_bbd1aecc70a7_23 e = .complete ↔ fulfilled check_bbd1aecc70a7_23 e :=
  complete_iff check_bbd1aecc70a7_23 e
example : tests check_bbd1aecc70a7_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《徐州市旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017efc5da3e27f95
原文节选
第十九条（节选）　旅游主管部门应当会同有关单位制定旅游形象宣传计划，
会同办理
-/
def check_fd78f67ece92_19 : Rule := ⟨.joint, "旅游主管部门", "会同有关单位", "制定旅游形象宣传计划"⟩
theorem rule_fd78f67ece92_19 (e : Evidence) :
    review check_fd78f67ece92_19 e = .complete ↔ fulfilled check_fd78f67ece92_19 e :=
  complete_iff check_fd78f67ece92_19 e
example : tests check_fd78f67ece92_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《徐州市旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017efc5da3e27f95
原文节选
第三十三条（节选）　旅游景区、旅游餐馆、旅游娱乐场所应当按照国家规定的标准设置旅游厕所。
依指定依据办理
-/
def check_fd78f67ece92_33 : Rule := ⟨.basis, "旅游景区、旅游餐馆、旅游娱乐场所", "按照国家规定的标准", "设置旅游厕所"⟩
theorem rule_fd78f67ece92_33 (e : Evidence) :
    review check_fd78f67ece92_33 e = .complete ↔ fulfilled check_fd78f67ece92_33 e :=
  complete_iff check_fd78f67ece92_33 e
example : tests check_fd78f67ece92_33 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《徐州市旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017efc5da3e27f95
原文节选
第四十五条（节选）　有关单位和个人应当如实说明情况、提供资料，
如实提供
-/
def check_fd78f67ece92_45 : Rule := ⟨.truthful, "有关单位和个人", "如实", "说明情况、提供资料"⟩
theorem rule_fd78f67ece92_45 (e : Evidence) :
    review check_fd78f67ece92_45 e = .complete ↔ fulfilled check_fd78f67ece92_45 e :=
  complete_iff check_fd78f67ece92_45 e
example : tests check_fd78f67ece92_45 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《徐州市村集体经济组织财务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017efc42de006b01
原文节选
第十七条（节选）　村集体经济组织成员因公务活动借款的，应当按照财务管理制度的规定履行借款手续，
依指定依据办理
-/
def check_430f518651dd_17 : Rule := ⟨.basis, "村集体经济组织成员因公务活动借款的，", "按照财务管理制度的规定", "履行借款手续"⟩
theorem rule_430f518651dd_17 (e : Evidence) :
    review check_430f518651dd_17 e = .complete ↔ fulfilled check_430f518651dd_17 e :=
  complete_iff check_430f518651dd_17 e
example : tests check_430f518651dd_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《徐州市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c8bd8af54c3
原文节选
第十五条（节选）　市、县（市）、区残疾人联合会应当每年向社会公布本地区用人单位按比例安排残疾人就业情况。
逐年办理
-/
def check_77dfcd2e29d2_15 : Rule := ⟨.period, "市、县（市）、区残疾人联合会", "每年", "向社会公布本地区用人单位按比例安排残疾人就业情况"⟩
theorem rule_77dfcd2e29d2_15 (e : Evidence) :
    review check_77dfcd2e29d2_15 e = .complete ↔ fulfilled check_77dfcd2e29d2_15 e :=
  complete_iff check_77dfcd2e29d2_15 e
example : tests check_77dfcd2e29d2_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《徐州市河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d279a311d0
原文节选
第七条（节选）　批准河道采砂规划的人民政府应当向社会公布河道采砂禁采区和禁采期；
社会公开
-/
def check_0080b88d8c11_7 : Rule := ⟨.publicNotice, "批准河道采砂规划的人民政府", "向社会", "公布河道采砂禁采区和禁采期"⟩
theorem rule_0080b88d8c11_7 (e : Evidence) :
    review check_0080b88d8c11_7 e = .complete ↔ fulfilled check_0080b88d8c11_7 e :=
  complete_iff check_0080b88d8c11_7 e
example : tests check_0080b88d8c11_7 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《徐州市河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d279a311d0
原文节选
第十六条（节选）　许可证有效期内，发生影响防洪工程设施或者其他公共设施安全等重大情况需要暂时停止采砂的，水行政主管部门或者流域管理机构、国土资源行政主管部门应当及时发布公告，
及时办理
-/
def check_0080b88d8c11_16 : Rule := ⟨.time, "许可证有效期内，发生影响防洪工程设施或者其他公共设施安全等重大情况需要暂时停止采砂的，水行政主管部门或者流域管理机构、国土资源行政主管部门", "及时", "发布公告"⟩
theorem rule_0080b88d8c11_16 (e : Evidence) :
    review check_0080b88d8c11_16 e = .complete ↔ fulfilled check_0080b88d8c11_16 e :=
  complete_iff check_0080b88d8c11_16 e
example : tests check_0080b88d8c11_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《徐州市消防救援条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b7285ec706920
原文节选
第二十七条（节选）　国家综合性消防救援队、政府专职消防救援队到达事故现场后，应当立即组织灾情侦察，
立即办理
-/
def check_352ab8a51149_27 : Rule := ⟨.time, "国家综合性消防救援队、政府专职消防救援队到达事故现场后，", "立即", "组织灾情侦察"⟩
theorem rule_352ab8a51149_27 (e : Evidence) :
    review check_352ab8a51149_27 e = .complete ↔ fulfilled check_352ab8a51149_27 e :=
  complete_iff check_352ab8a51149_27 e
example : tests check_352ab8a51149_27 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《徐州市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6ef77fc90a88
原文节选
第八条（节选）　住房和城乡建设、文物等部门，应当会同消防救援机构对历史文化名城、名镇、名村、历史街区的开发、改造和古建筑的修缮、使用制定专门的消防安全管理规定，
会同办理
-/
def check_87418de26d2b_8 : Rule := ⟨.joint, "住房和城乡建设、文物等部门，", "会同消防救援机构", "对历史文化名城、名镇、名村、历史街区的开发、改造和古建筑的修缮、使用制定专门的消防安全管理规定"⟩
theorem rule_87418de26d2b_8 (e : Evidence) :
    review check_87418de26d2b_8 e = .complete ↔ fulfilled check_87418de26d2b_8 e :=
  complete_iff check_87418de26d2b_8 e
example : tests check_87418de26d2b_8 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《徐州市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6ef77fc90a88
原文节选
第三十八条（节选）　发生火灾时，单位应当立即启动灭火和应急疏散预案，
立即办理
-/
def check_87418de26d2b_38 : Rule := ⟨.time, "发生火灾时，单位", "立即", "启动灭火和应急疏散预案"⟩
theorem rule_87418de26d2b_38 (e : Evidence) :
    review check_87418de26d2b_38 e = .complete ↔ fulfilled check_87418de26d2b_38 e :=
  complete_iff check_87418de26d2b_38 e
example : tests check_87418de26d2b_38 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《徐州市淮海战役红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290195412a6efe20d7
原文节选
第二十一条（节选）　淮海战役烈士纪念塔管理机构应当会同有关部门对淮海战役亲历者、见证者的采访和口述记忆开展抢救性收集、保存工作。
会同办理
-/
def check_735915ceab09_21 : Rule := ⟨.joint, "淮海战役烈士纪念塔管理机构", "会同有关部门", "对淮海战役亲历者、见证者的采访和口述记忆开展抢救性收集、保存工作"⟩
theorem rule_735915ceab09_21 (e : Evidence) :
    review check_735915ceab09_21 e = .complete ↔ fulfilled check_735915ceab09_21 e :=
  complete_iff check_735915ceab09_21 e
example : tests check_735915ceab09_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《徐州市爱国卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cad1680b3b
原文节选
第二十三条（节选）　爱卫会应当定期检查、评价各部门、各单位爱国卫生工作情况，
周期办理
-/
def check_e049e6c4dd10_23 : Rule := ⟨.period, "爱卫会", "定期", "检查、评价各部门、各单位爱国卫生工作情况"⟩
theorem rule_e049e6c4dd10_23 (e : Evidence) :
    review check_e049e6c4dd10_23 e = .complete ↔ fulfilled check_e049e6c4dd10_23 e :=
  complete_iff check_e049e6c4dd10_23 e
example : tests check_e049e6c4dd10_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《徐州市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080710edf7160
原文节选
第十六条（节选）　对列入国家强制回收名录的产品和包装物应当按照国家规定予以回收。
依指定依据办理
-/
def check_ccf36245318f_16 : Rule := ⟨.basis, "对列入国家强制回收名录的产品和包装物", "按照国家规定", "予以回收"⟩
theorem rule_ccf36245318f_16 (e : Evidence) :
    review check_ccf36245318f_16 e = .complete ↔ fulfilled check_ccf36245318f_16 e :=
  complete_iff check_ccf36245318f_16 e
example : tests check_ccf36245318f_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《徐州市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080710edf7160
原文节选
第四十一条（节选）　生活垃圾处理收费标准应当及时向社会公布。
及时办理
-/
def check_ccf36245318f_41 : Rule := ⟨.time, "生活垃圾处理收费标准", "及时", "向社会公布"⟩
theorem rule_ccf36245318f_41 (e : Evidence) :
    review check_ccf36245318f_41 e = .complete ↔ fulfilled check_ccf36245318f_41 e :=
  complete_iff check_ccf36245318f_41 e
example : tests check_ccf36245318f_41 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《徐州市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080710edf7160
原文节选
第四十四条（节选）　接到举报的部门应当及时处理并对举报人的相关信息予以保密；
及时办理
-/
def check_ccf36245318f_44 : Rule := ⟨.time, "接到举报的部门", "及时", "处理并对举报人的相关信息予以保密"⟩
theorem rule_ccf36245318f_44 (e : Evidence) :
    review check_ccf36245318f_44 e = .complete ↔ fulfilled check_ccf36245318f_44 e :=
  complete_iff check_ccf36245318f_44 e
example : tests check_ccf36245318f_44 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《徐州市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a90018658001bb267e8
原文节选
第三十九条（节选）　特种设备安全监督管理部门在接到电梯事故报告后，应当立即赶赴现场组织救援、核实事故情况，
立即办理
-/
def check_5df0436db855_39 : Rule := ⟨.time, "特种设备安全监督管理部门在接到电梯事故报告后，", "立即", "赶赴现场组织救援、核实事故情况"⟩
theorem rule_5df0436db855_39 (e : Evidence) :
    review check_5df0436db855_39 e = .complete ↔ fulfilled check_5df0436db855_39 e :=
  complete_iff check_5df0436db855_39 e
example : tests check_5df0436db855_39 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《徐州市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d6529fce00b6
原文节选
第十九条（节选）　水行政主管部门进行用水情况考核、抽查或者调查时，用水户应当如实提供其全年实际生产、经营、服务总量等资料，
如实提供
-/
def check_0ff0dd7d5023_19 : Rule := ⟨.truthful, "水行政主管部门进行用水情况考核、抽查或者调查时，用水户", "如实", "提供其全年实际生产、经营、服务总量等资料"⟩
theorem rule_0ff0dd7d5023_19 (e : Evidence) :
    review check_0ff0dd7d5023_19 e = .complete ↔ fulfilled check_0ff0dd7d5023_19 e :=
  complete_iff check_0ff0dd7d5023_19 e
example : tests check_0ff0dd7d5023_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《徐州市行政执法监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d4153c1332
原文节选
第七条（节选）　规范性文件被依法撤销、变更的，作出决定的机关，应当及时公布撤销、变更决定。
及时办理
-/
def check_e3947e19bafc_7 : Rule := ⟨.time, "规范性文件被依法撤销、变更的，作出决定的机关，", "及时", "公布撤销、变更决定"⟩
theorem rule_e3947e19bafc_7 (e : Evidence) :
    review check_e3947e19bafc_7 e = .complete ↔ fulfilled check_e3947e19bafc_7 e :=
  complete_iff check_e3947e19bafc_7 e
example : tests check_e3947e19bafc_7 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《徐州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cad10a9bb0e0e
原文节选
第三十一条（节选）　暂时无法恢复运行的，应当及时组织乘客换乘，
及时办理
-/
def check_9394495c249c_31 : Rule := ⟨.time, "暂时无法恢复运行的，", "及时", "组织乘客换乘"⟩
theorem rule_9394495c249c_31 (e : Evidence) :
    review check_9394495c249c_31 e = .complete ↔ fulfilled check_9394495c249c_31 e :=
  complete_iff check_9394495c249c_31 e
example : tests check_9394495c249c_31 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《徐州市骆马湖水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0807214c50f65
原文节选
第十二条（节选）　在骆马湖区域内举办水上运动活动或者赛事，举办方应当及时收集处理废弃物，
及时办理
-/
def check_1933e621584d_12 : Rule := ⟨.time, "在骆马湖区域内举办水上运动活动或者赛事，举办方", "及时", "收集处理废弃物"⟩
theorem rule_1933e621584d_12 (e : Evidence) :
    review check_1933e621584d_12 e = .complete ↔ fulfilled check_1933e621584d_12 e :=
  complete_iff check_1933e621584d_12 e
example : tests check_1933e621584d_12 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《徐州市骆马湖水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0807214c50f65
原文节选
第二十九条（节选）　生态环境部门应当会同有关部门对骆马湖区域内既有排污口开展排查，
会同办理
-/
def check_1933e621584d_29 : Rule := ⟨.joint, "生态环境部门", "会同有关部门", "对骆马湖区域内既有排污口开展排查"⟩
theorem rule_1933e621584d_29 (e : Evidence) :
    review check_1933e621584d_29 e = .complete ↔ fulfilled check_1933e621584d_29 e :=
  complete_iff check_1933e621584d_29 e
example : tests check_1933e621584d_29 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《徐州市骆马湖水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0807214c50f65
原文节选
第三十一条（节选）　相关县级人民政府应当定期向本级人民代表大会或者人民代表大会常务委员会报告骆马湖水环境保护工作开展情况；
周期办理
-/
def check_1933e621584d_31 : Rule := ⟨.period, "相关县级人民政府", "定期", "向本级人民代表大会或者人民代表大会常务委员会报告骆马湖水环境保护工作开展情况"⟩
theorem rule_1933e621584d_31 (e : Evidence) :
    review check_1933e621584d_31 e = .complete ↔ fulfilled check_1933e621584d_31 e :=
  complete_iff check_1933e621584d_31 e
example : tests check_1933e621584d_31 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《徐州观音国际机场净空和电磁环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca40eb6c26bcf
原文节选
第十六条（节选）　机场管理机构发现航空无线电专用频率受到干扰时，应当立即采取排查措施，
立即办理
-/
def check_7d45c635e10f_16 : Rule := ⟨.time, "机场管理机构发现航空无线电专用频率受到干扰时，", "立即", "采取排查措施"⟩
theorem rule_7d45c635e10f_16 (e : Evidence) :
    review check_7d45c635e10f_16 e = .complete ↔ fulfilled check_7d45c635e10f_16 e :=
  complete_iff check_7d45c635e10f_16 e
example : tests check_7d45c635e10f_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
