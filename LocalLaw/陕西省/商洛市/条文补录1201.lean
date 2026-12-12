import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《商洛市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2997df740558
原文节选
第八十二条（节选）　对于业主提出的合理意见，物业服务企业应当及时予以解决；
及时办理
-/
def check_fce4f4cb8ec2_82 : Rule := ⟨.time, "对于业主提出的合理意见，物业服务企业", "及时", "予以解决"⟩
theorem rule_fce4f4cb8ec2_82 (e : Evidence) :
    review check_fce4f4cb8ec2_82 e = .complete ↔ fulfilled check_fce4f4cb8ec2_82 e :=
  complete_iff check_fce4f4cb8ec2_82 e
example : tests check_fce4f4cb8ec2_82 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《商洛市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001882903facf24f0
原文节选
第十七条（节选）　养犬登记和年检应当按照相关规定缴纳限制养犬管理费。
依指定依据办理
-/
def check_2c9f7054c36e_17 : Rule := ⟨.basis, "养犬登记和年检", "按照相关规定", "缴纳限制养犬管理费"⟩
theorem rule_2c9f7054c36e_17 (e : Evidence) :
    review check_2c9f7054c36e_17 e = .complete ↔ fulfilled check_2c9f7054c36e_17 e :=
  complete_iff check_2c9f7054c36e_17 e
example : tests check_2c9f7054c36e_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《商洛市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001882903facf24f0
原文节选
第三十四条（节选）　犬只伤害他人的，养犬人应当立即将被伤害人送至医疗机构诊治，
立即办理
-/
def check_2c9f7054c36e_34 : Rule := ⟨.time, "犬只伤害他人的，养犬人", "立即", "将被伤害人送至医疗机构诊治"⟩
theorem rule_2c9f7054c36e_34 (e : Evidence) :
    review check_2c9f7054c36e_34 e = .complete ↔ fulfilled check_2c9f7054c36e_34 e :=
  complete_iff check_2c9f7054c36e_34 e
example : tests check_2c9f7054c36e_34 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《商洛市农村居民饮水安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feada332b1a8b
原文节选
第十七条（节选）　市、县（区）水行政主管部门应当会同发改、卫生健康、生态环境、自然资源、规划、建设等部门编制农村居民饮水安全工程发展规划，
会同办理
-/
def check_fa45f9e20bd7_17 : Rule := ⟨.joint, "市、县（区）水行政主管部门", "会同发改、卫生健康、生态环境、自然资源、规划、建设等部门", "编制农村居民饮水安全工程发展规划"⟩
theorem rule_fa45f9e20bd7_17 (e : Evidence) :
    review check_fa45f9e20bd7_17 e = .complete ↔ fulfilled check_fa45f9e20bd7_17 e :=
  complete_iff check_fa45f9e20bd7_17 e
example : tests check_fa45f9e20bd7_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《商洛市农村居民饮水安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feada332b1a8b
原文节选
第三十七条（节选）　市、县（区）人民政府水行政主管部门应当会同有关部门制定农村居民饮水安全保障应急预案，
会同办理
-/
def check_fa45f9e20bd7_37 : Rule := ⟨.joint, "市、县（区）人民政府水行政主管部门", "会同有关部门", "制定农村居民饮水安全保障应急预案"⟩
theorem rule_fa45f9e20bd7_37 (e : Evidence) :
    review check_fa45f9e20bd7_37 e = .complete ↔ fulfilled check_fa45f9e20bd7_37 e :=
  complete_iff check_fa45f9e20bd7_37 e
example : tests check_fa45f9e20bd7_37 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《商洛市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b293bee11f78
原文节选
第四十一条（节选）　修改情况应当及时向常务委员会会议报告。
及时办理
-/
def check_00137d7bc0d4_41 : Rule := ⟨.time, "修改情况", "及时", "向常务委员会会议报告"⟩
theorem rule_00137d7bc0d4_41 (e : Evidence) :
    review check_00137d7bc0d4_41 e = .complete ↔ fulfilled check_00137d7bc0d4_41 e :=
  complete_iff check_00137d7bc0d4_41 e
example : tests check_00137d7bc0d4_41 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《商洛市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b293bee11f78
原文节选
第四十二条（节选）　市地方性法规公布后，法规文本以及法规草案的说明、审议结果的报告等，应当及时在商洛市人民代表大会常务委员会公报、中国人大网、陕西人大网、商洛人大网以及商洛日报上刊载。
及时办理
-/
def check_00137d7bc0d4_42 : Rule := ⟨.time, "市地方性法规公布后，法规文本以及法规草案的说明、审议结果的报告等，", "及时", "在商洛市人民代表大会常务委员会公报、中国人大网、陕西人大网、商洛人大网以及商洛日报上刊载"⟩
theorem rule_00137d7bc0d4_42 (e : Evidence) :
    review check_00137d7bc0d4_42 e = .complete ↔ fulfilled check_00137d7bc0d4_42 e :=
  complete_iff check_00137d7bc0d4_42 e
example : tests check_00137d7bc0d4_42 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《商洛市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b293bee11f78
原文节选
第五十四条（节选）　市地方性法规与新制定或者修改的省地方性法规对同一事项规定不一致的，适用省地方性法规，市地方性法规应当及时修改或者废止。
及时办理
-/
def check_00137d7bc0d4_54 : Rule := ⟨.time, "市地方性法规与新制定或者修改的省地方性法规对同一事项规定不一致的，适用省地方性法规，市地方性法规", "及时", "修改或者废止"⟩
theorem rule_00137d7bc0d4_54 (e : Evidence) :
    review check_00137d7bc0d4_54 e = .complete ↔ fulfilled check_00137d7bc0d4_54 e :=
  complete_iff check_00137d7bc0d4_54 e
example : tests check_00137d7bc0d4_54 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《商洛市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feae26cc81ac9
原文节选
第十一条（节选）　向大气排放污染物的企业事业单位和其他生产经营者，应当按照法律法规和国务院生态环境主管部门的规定设置大气污染物排放口。
依指定依据办理
-/
def check_b5e6b62656eb_11 : Rule := ⟨.basis, "向大气排放污染物的企业事业单位和其他生产经营者，", "按照法律法规和国务院生态环境主管部门的规定", "设置大气污染物排放口"⟩
theorem rule_b5e6b62656eb_11 (e : Evidence) :
    review check_b5e6b62656eb_11 e = .complete ↔ fulfilled check_b5e6b62656eb_11 e :=
  complete_iff check_b5e6b62656eb_11 e
example : tests check_b5e6b62656eb_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《商洛市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018e54926a9a3a09
原文节选
第七条（节选）　市、县（区）住房和城乡建设部门应当会同自然资源、生态环境、城市管理、水利等部门编制市、县（区）海绵城市建设专项规划，
会同办理
-/
def check_1b6df95c55ff_7 : Rule := ⟨.joint, "市、县（区）住房和城乡建设部门", "会同自然资源、生态环境、城市管理、水利等部门", "编制市、县（区）海绵城市建设专项规划"⟩
theorem rule_1b6df95c55ff_7 (e : Evidence) :
    review check_1b6df95c55ff_7 e = .complete ↔ fulfilled check_1b6df95c55ff_7 e :=
  complete_iff check_1b6df95c55ff_7 e
example : tests check_1b6df95c55ff_7 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《商洛市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018e54926a9a3a09
原文节选
第十七条（节选）　海绵城市设施建设单位和运营维护责任主体应当及时将海绵城市项目规划、设计、建设、管理等基本信息接入海绵城市监测管控平台。
及时办理
-/
def check_1b6df95c55ff_17 : Rule := ⟨.time, "海绵城市设施建设单位和运营维护责任主体", "及时", "将海绵城市项目规划、设计、建设、管理等基本信息接入海绵城市监测管控平台"⟩
theorem rule_1b6df95c55ff_17 (e : Evidence) :
    review check_1b6df95c55ff_17 e = .complete ↔ fulfilled check_1b6df95c55ff_17 e :=
  complete_iff check_1b6df95c55ff_17 e
example : tests check_1b6df95c55ff_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
