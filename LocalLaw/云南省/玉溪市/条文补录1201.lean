import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《玉溪市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a32f3879a321d
原文节选
第十条（节选）　县（市、区）人民政府农业农村主管部门应当会同有关部门编制农村人居环境治理方案，
会同办理
-/
def check_2d4b794c1475_10 : Rule := ⟨.joint, "县（市、区）人民政府农业农村主管部门", "会同有关部门", "编制农村人居环境治理方案"⟩
theorem rule_2d4b794c1475_10 (e : Evidence) :
    review check_2d4b794c1475_10 e = .complete ↔ fulfilled check_2d4b794c1475_10 e :=
  complete_iff check_2d4b794c1475_10 e
example : tests check_2d4b794c1475_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《玉溪市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a32f3879a321d
原文节选
第十一条（节选）　村（居）民委员会发现违法违规建设行为应当及时劝阻、制止并报告。
及时办理
-/
def check_2d4b794c1475_11 : Rule := ⟨.time, "村（居）民委员会发现违法违规建设行为", "及时", "劝阻、制止并报告"⟩
theorem rule_2d4b794c1475_11 (e : Evidence) :
    review check_2d4b794c1475_11 e = .complete ↔ fulfilled check_2d4b794c1475_11 e :=
  complete_iff check_2d4b794c1475_11 e
example : tests check_2d4b794c1475_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《玉溪市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a32f3879a321d
原文节选
第三十二条（节选）　从事畜禽养殖的单位和个人应当按照有关规定处理畜禽粪污和病死畜禽，
依指定依据办理
-/
def check_2d4b794c1475_32 : Rule := ⟨.basis, "从事畜禽养殖的单位和个人", "按照有关规定", "处理畜禽粪污和病死畜禽"⟩
theorem rule_2d4b794c1475_32 (e : Evidence) :
    review check_2d4b794c1475_32 e = .complete ↔ fulfilled check_2d4b794c1475_32 e :=
  complete_iff check_2d4b794c1475_32 e
example : tests check_2d4b794c1475_32 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《玉溪市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281e82a95fdb
原文节选
第二十三条（节选）　养护责任人不修剪的，城镇绿化行政主管部门应当及时组织修剪，
及时办理
-/
def check_841d63c6c2e1_23 : Rule := ⟨.time, "养护责任人不修剪的，城镇绿化行政主管部门", "及时", "组织修剪"⟩
theorem rule_841d63c6c2e1_23 (e : Evidence) :
    review check_841d63c6c2e1_23 e = .complete ↔ fulfilled check_841d63c6c2e1_23 e :=
  complete_iff check_841d63c6c2e1_23 e
example : tests check_841d63c6c2e1_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《玉溪市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817db1b755017dc15b7270261f
原文节选
第二十六条（节选）　市、县（市、区）精神文明建设指导委员会工作机构应当定期组织开展文明城市、文明村镇、文明单位、文明家庭、文明校园等精神文明创建活动。
周期办理
-/
def check_ebc49b155cab_26 : Rule := ⟨.period, "市、县（市、区）精神文明建设指导委员会工作机构", "定期", "组织开展文明城市、文明村镇、文明单位、文明家庭、文明校园等精神文明创建活动"⟩
theorem rule_ebc49b155cab_26 (e : Evidence) :
    review check_ebc49b155cab_26 e = .complete ↔ fulfilled check_ebc49b155cab_26 e :=
  complete_iff check_ebc49b155cab_26 e
example : tests check_ebc49b155cab_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《玉溪市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817db1b755017dc15b7270261f
原文节选
第三十三条（节选）　受理投诉、举报的部门应当向社会公开不文明行为投诉举报方式、受理程序和办结时限，
社会公开
-/
def check_ebc49b155cab_33 : Rule := ⟨.publicNotice, "受理投诉、举报的部门", "向社会", "公开不文明行为投诉举报方式、受理程序和办结时限"⟩
theorem rule_ebc49b155cab_33 (e : Evidence) :
    review check_ebc49b155cab_33 e = .complete ↔ fulfilled check_ebc49b155cab_33 e :=
  complete_iff check_ebc49b155cab_33 e
example : tests check_ebc49b155cab_33 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《玉溪市森林防火条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01634e4236fd43b6
原文节选
第十四条（节选）　市、县（区）人民政府森林防火主管部门应当会同有关部门编制本行政区域森林防火中期、长期规划，
会同办理
-/
def check_0fb1064fbee3_14 : Rule := ⟨.joint, "市、县（区）人民政府森林防火主管部门", "会同有关部门", "编制本行政区域森林防火中期、长期规划"⟩
theorem rule_0fb1064fbee3_14 (e : Evidence) :
    review check_0fb1064fbee3_14 e = .complete ↔ fulfilled check_0fb1064fbee3_14 e :=
  complete_iff check_0fb1064fbee3_14 e
example : tests check_0fb1064fbee3_14 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《玉溪市森林防火条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01634e4236fd43b6
原文节选
第二十四条（节选）　市、县（区）人民政府森林防火指挥机构应当定期组织开展森林防火安全检查，
周期办理
-/
def check_0fb1064fbee3_24 : Rule := ⟨.period, "市、县（区）人民政府森林防火指挥机构", "定期", "组织开展森林防火安全检查"⟩
theorem rule_0fb1064fbee3_24 (e : Evidence) :
    review check_0fb1064fbee3_24 e = .complete ↔ fulfilled check_0fb1064fbee3_24 e :=
  complete_iff check_0fb1064fbee3_24 e
example : tests check_0fb1064fbee3_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《玉溪市森林防火条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01634e4236fd43b6
原文节选
第三十条（节选）　任何单位和个人发现森林火灾隐患或者森林火灾，应当立即拨打森林火警电话。
立即办理
-/
def check_0fb1064fbee3_30 : Rule := ⟨.time, "任何单位和个人发现森林火灾隐患或者森林火灾，", "立即", "拨打森林火警电话"⟩
theorem rule_0fb1064fbee3_30 (e : Evidence) :
    review check_0fb1064fbee3_30 e = .complete ↔ fulfilled check_0fb1064fbee3_30 e :=
  complete_iff check_0fb1064fbee3_30 e
example : tests check_0fb1064fbee3_30 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《玉溪市森林防火条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01634e4236fd43b6
原文节选
第三十三条（节选）　森林火灾扑灭后，应当及时返还被征用的物资、设备和交通运输工具，
及时办理
-/
def check_0fb1064fbee3_33 : Rule := ⟨.time, "森林火灾扑灭后，", "及时", "返还被征用的物资、设备和交通运输工具"⟩
theorem rule_0fb1064fbee3_33 (e : Evidence) :
    review check_0fb1064fbee3_33 e = .complete ↔ fulfilled check_0fb1064fbee3_33 e :=
  complete_iff check_0fb1064fbee3_33 e
example : tests check_0fb1064fbee3_33 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《玉溪市泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01de956b43552
原文节选
第七条（节选）　县（市、区）人民政府水行政主管部门应当会同生态环境、自然资源、文化和旅游等有关部门开展泉域水资源调查，
会同办理
-/
def check_aa6ea792ce09_7 : Rule := ⟨.joint, "县（市、区）人民政府水行政主管部门", "会同生态环境、自然资源、文化和旅游等有关部门", "开展泉域水资源调查"⟩
theorem rule_aa6ea792ce09_7 (e : Evidence) :
    review check_aa6ea792ce09_7 e = .complete ↔ fulfilled check_aa6ea792ce09_7 e :=
  complete_iff check_aa6ea792ce09_7 e
example : tests check_aa6ea792ce09_7 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《玉溪市革命遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13416bbee7a89
原文节选
第十六条（节选）　市、县（市、区）人民政府应当定期组织开展革命遗址普查或者专项调查，
周期办理
-/
def check_5db6512e4cd0_16 : Rule := ⟨.period, "市、县（市、区）人民政府", "定期", "组织开展革命遗址普查或者专项调查"⟩
theorem rule_5db6512e4cd0_16 (e : Evidence) :
    review check_5db6512e4cd0_16 e = .complete ↔ fulfilled check_5db6512e4cd0_16 e :=
  complete_iff check_5db6512e4cd0_16 e
example : tests check_5db6512e4cd0_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
