import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《镇江市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f334eba6104f
原文节选
第六十五条（节选）　建筑物专有部分存在安全隐患，危及公共利益或者他人合法权益的，有关业主应当及时采取修缮以及其他消除危险的安全治理措施。
及时办理
-/
def check_d7f796a17a9e_65 : Rule := ⟨.time, "建筑物专有部分存在安全隐患，危及公共利益或者他人合法权益的，有关业主", "及时", "采取修缮以及其他消除危险的安全治理措施"⟩
theorem rule_d7f796a17a9e_65 (e : Evidence) :
    review check_d7f796a17a9e_65 e = .complete ↔ fulfilled check_d7f796a17a9e_65 e :=
  complete_iff check_d7f796a17a9e_65 e
example : tests check_d7f796a17a9e_65 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《镇江市农村公路条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167e01388444443
原文节选
第三条（节选）　考核结果应当及时向社会公布。
及时办理
-/
def check_55469f52a95f_3 : Rule := ⟨.time, "考核结果", "及时", "向社会公布"⟩
theorem rule_55469f52a95f_3 (e : Evidence) :
    review check_55469f52a95f_3 e = .complete ↔ fulfilled check_55469f52a95f_3 e :=
  complete_iff check_55469f52a95f_3 e
example : tests check_55469f52a95f_3 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《镇江市农村公路条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167e01388444443
原文节选
第三十四条（节选）　因自然灾害或者其他突发事件导致农村公路中断的，辖市（区）人民政府和镇人民政府、街道办事处应当及时组织力量抢修、抢险，
及时办理
-/
def check_55469f52a95f_34 : Rule := ⟨.time, "因自然灾害或者其他突发事件导致农村公路中断的，辖市（区）人民政府和镇人民政府、街道办事处", "及时", "组织力量抢修、抢险"⟩
theorem rule_55469f52a95f_34 (e : Evidence) :
    review check_55469f52a95f_34 e = .complete ↔ fulfilled check_55469f52a95f_34 e :=
  complete_iff check_55469f52a95f_34 e
example : tests check_55469f52a95f_34 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《镇江市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61ed54f35ab8
原文节选
第六十五条（节选）　地方性法规施行后上位法制定、修改或者废止的，市有关主管部门等应当及时对地方性法规进行清理，
及时办理
-/
def check_a006f5967c82_65 : Rule := ⟨.time, "地方性法规施行后上位法制定、修改或者废止的，市有关主管部门等", "及时", "对地方性法规进行清理"⟩
theorem rule_a006f5967c82_65 (e : Evidence) :
    review check_a006f5967c82_65 e = .complete ↔ fulfilled check_a006f5967c82_65 e :=
  complete_iff check_a006f5967c82_65 e
example : tests check_a006f5967c82_65 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《镇江市南朝陵墓石刻保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b738b6eaa0e2f
原文节选
第十条（节选）　南朝陵墓石刻保护范围内的土地应当按照国家有关规定确定为文物古迹用地，
依指定依据办理
-/
def check_c90b427a2c0c_10 : Rule := ⟨.basis, "南朝陵墓石刻保护范围内的土地", "按照国家有关规定", "确定为文物古迹用地"⟩
theorem rule_c90b427a2c0c_10 (e : Evidence) :
    review check_c90b427a2c0c_10 e = .complete ↔ fulfilled check_c90b427a2c0c_10 e :=
  complete_iff check_c90b427a2c0c_10 e
example : tests check_c90b427a2c0c_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《镇江市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc10d8e50076f
原文节选
第四十条（节选）　市、县级市（区）人民政府应当定期组织有关部门和专家对本行政区域内历史文化名城保护对象进行检查与评估，
周期办理
-/
def check_cb9e1d1b3a21_40 : Rule := ⟨.period, "市、县级市（区）人民政府", "定期", "组织有关部门和专家对本行政区域内历史文化名城保护对象进行检查与评估"⟩
theorem rule_cb9e1d1b3a21_40 (e : Evidence) :
    review check_cb9e1d1b3a21_40 e = .complete ↔ fulfilled check_cb9e1d1b3a21_40 e :=
  complete_iff check_cb9e1d1b3a21_40 e
example : tests check_cb9e1d1b3a21_40 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《镇江市山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084f165343603
原文节选
第十七条（节选）　市自然资源主管部门应当会同有关部门开展山体资源本底调查，
会同办理
-/
def check_f497d4000a5c_17 : Rule := ⟨.joint, "市自然资源主管部门", "会同有关部门", "开展山体资源本底调查"⟩
theorem rule_f497d4000a5c_17 (e : Evidence) :
    review check_f497d4000a5c_17 e = .complete ↔ fulfilled check_f497d4000a5c_17 e :=
  complete_iff check_f497d4000a5c_17 e
example : tests check_f497d4000a5c_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《镇江市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084f1d7c92963
原文节选
第六条（节选）　生态环境主管部门应当向社会公布举报电话、电子邮箱、微信公众号、官方网站等，
社会公开
-/
def check_1e7b3b9168d1_6 : Rule := ⟨.publicNotice, "生态环境主管部门", "向社会", "公布举报电话、电子邮箱、微信公众号、官方网站等"⟩
theorem rule_1e7b3b9168d1_6 (e : Evidence) :
    review check_1e7b3b9168d1_6 e = .complete ↔ fulfilled check_1e7b3b9168d1_6 e :=
  complete_iff check_1e7b3b9168d1_6 e
example : tests check_1e7b3b9168d1_6 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《镇江市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f3342a5b1046
原文节选
第二十条（节选）　市精神文明建设机构应当定期对重点治理工作进行评估，
周期办理
-/
def check_a13ccf2e9f5c_20 : Rule := ⟨.period, "市精神文明建设机构", "定期", "对重点治理工作进行评估"⟩
theorem rule_a13ccf2e9f5c_20 (e : Evidence) :
    review check_a13ccf2e9f5c_20 e = .complete ↔ fulfilled check_a13ccf2e9f5c_20 e :=
  complete_iff check_a13ccf2e9f5c_20 e
example : tests check_a13ccf2e9f5c_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《镇江市未成年残疾人保障规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca4ca28204eb2
原文节选
第十一条（节选）　家庭照护确有困难的，应当及时告知所在地镇人民政府、街道办事处，
及时办理
-/
def check_f7c25936246c_11 : Rule := ⟨.time, "家庭照护确有困难的，", "及时", "告知所在地镇人民政府、街道办事处"⟩
theorem rule_f7c25936246c_11 (e : Evidence) :
    review check_f7c25936246c_11 e = .complete ↔ fulfilled check_f7c25936246c_11 e :=
  complete_iff check_f7c25936246c_11 e
example : tests check_f7c25936246c_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《镇江市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084f24c26360c
原文节选
第七条（节选）　河道整治方案与整治情况应当及时向社会公布。
及时办理
-/
def check_1fdde00d4b74_7 : Rule := ⟨.time, "河道整治方案与整治情况", "及时", "向社会公布"⟩
theorem rule_1fdde00d4b74_7 (e : Evidence) :
    review check_1fdde00d4b74_7 e = .complete ↔ fulfilled check_1fdde00d4b74_7 e :=
  complete_iff check_1fdde00d4b74_7 e
example : tests check_1fdde00d4b74_7 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《镇江市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b739195ff03c3
原文节选
第八条（节选）　市、县级市（区）人民政府应当按照国家和省的规定建立政府消防救援队。
依指定依据办理
-/
def check_5f98bc38da1f_8 : Rule := ⟨.basis, "市、县级市（区）人民政府", "按照国家和省的规定", "建立政府消防救援队"⟩
theorem rule_5f98bc38da1f_8 (e : Evidence) :
    review check_5f98bc38da1f_8 e = .complete ↔ fulfilled check_5f98bc38da1f_8 e :=
  complete_iff check_5f98bc38da1f_8 e
example : tests check_5f98bc38da1f_8 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《镇江市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b739195ff03c3
原文节选
第二十八条（节选）　电力设施产权人及其委托管理人应当定期对供电设施、电气线路进行检测，
周期办理
-/
def check_5f98bc38da1f_28 : Rule := ⟨.period, "电力设施产权人及其委托管理人", "定期", "对供电设施、电气线路进行检测"⟩
theorem rule_5f98bc38da1f_28 (e : Evidence) :
    review check_5f98bc38da1f_28 e = .complete ↔ fulfilled check_5f98bc38da1f_28 e :=
  complete_iff check_5f98bc38da1f_28 e
example : tests check_5f98bc38da1f_28 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《镇江市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b739195ff03c3
原文节选
第三十四条（节选）　政府消防救援队、单位专职消防队实行二十四小时执勤制度，接到火警后，应当立即赶赴火灾现场，
立即办理
-/
def check_5f98bc38da1f_34 : Rule := ⟨.time, "政府消防救援队、单位专职消防队实行二十四小时执勤制度，接到火警后，", "立即", "赶赴火灾现场"⟩
theorem rule_5f98bc38da1f_34 (e : Evidence) :
    review check_5f98bc38da1f_34 e = .complete ↔ fulfilled check_5f98bc38da1f_34 e :=
  complete_iff check_5f98bc38da1f_34 e
example : tests check_5f98bc38da1f_34 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《镇江市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b739195ff03c3
原文节选
第三十五条（节选）　单位发生火灾，应当立即报警、疏散人员、组织力量扑救，
立即办理
-/
def check_5f98bc38da1f_35 : Rule := ⟨.time, "单位发生火灾，", "立即", "报警、疏散人员、组织力量扑救"⟩
theorem rule_5f98bc38da1f_35 (e : Evidence) :
    review check_5f98bc38da1f_35 e = .complete ↔ fulfilled check_5f98bc38da1f_35 e :=
  complete_iff check_5f98bc38da1f_35 e
example : tests check_5f98bc38da1f_35 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《镇江市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017588731209528c
原文节选
第二十九条（节选）　电梯发生困人事件、伤人事故时，电梯使用单位应当立即启动电梯事故应急专项预案，
立即办理
-/
def check_e68a25aa4d11_29 : Rule := ⟨.time, "电梯发生困人事件、伤人事故时，电梯使用单位", "立即", "启动电梯事故应急专项预案"⟩
theorem rule_e68a25aa4d11_29 (e : Evidence) :
    review check_e68a25aa4d11_29 e = .complete ↔ fulfilled check_e68a25aa4d11_29 e :=
  complete_iff check_e68a25aa4d11_29 e
example : tests check_e68a25aa4d11_29 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《镇江市长江岸线资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084f0bc032954
原文节选
第三十三条（节选）　从事长江采砂活动的单位和个人应当按照河道采砂许可证的规定进行开采，
依指定依据办理
-/
def check_6e25e1714a0c_33 : Rule := ⟨.basis, "从事长江采砂活动的单位和个人", "按照河道采砂许可证的规定", "进行开采"⟩
theorem rule_6e25e1714a0c_33 (e : Evidence) :
    review check_6e25e1714a0c_33 e = .complete ↔ fulfilled check_6e25e1714a0c_33 e :=
  complete_iff check_6e25e1714a0c_33 e
example : tests check_6e25e1714a0c_33 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
