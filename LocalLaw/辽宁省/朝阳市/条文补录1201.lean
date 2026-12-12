import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《朝阳市乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c61e5403745d1
原文节选
第十四条（节选）　畜禽养殖专业户、畜禽散养户应当及时对畜禽粪便、畜禽尸体、污水等进行收集、贮存、清运，
及时办理
-/
def check_2d3b9e49639d_14 : Rule := ⟨.time, "畜禽养殖专业户、畜禽散养户", "及时", "对畜禽粪便、畜禽尸体、污水等进行收集、贮存、清运"⟩
theorem rule_2d3b9e49639d_14 (e : Evidence) :
    review check_2d3b9e49639d_14 e = .complete ↔ fulfilled check_2d3b9e49639d_14 e :=
  complete_iff check_2d3b9e49639d_14 e
example : tests check_2d3b9e49639d_14 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《朝阳市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196b45203c35d48
原文节选
第十六条（节选）　保护规划应当按照有关法律法规的规定报送审批。
依指定依据办理
-/
def check_5a7a2972cd09_16 : Rule := ⟨.basis, "保护规划", "按照有关法律法规的规定", "报送审批"⟩
theorem rule_5a7a2972cd09_16 (e : Evidence) :
    review check_5a7a2972cd09_16 e = .complete ↔ fulfilled check_5a7a2972cd09_16 e :=
  complete_iff check_5a7a2972cd09_16 e
example : tests check_5a7a2972cd09_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《朝阳市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196b45203c35d48
原文节选
第十七条（节选）　保护规划的组织编制机关应当及时公布经依法批准的保护规划。
及时办理
-/
def check_5a7a2972cd09_17 : Rule := ⟨.time, "保护规划的组织编制机关", "及时", "公布经依法批准的保护规划"⟩
theorem rule_5a7a2972cd09_17 (e : Evidence) :
    review check_5a7a2972cd09_17 e = .complete ↔ fulfilled check_5a7a2972cd09_17 e :=
  complete_iff check_5a7a2972cd09_17 e
example : tests check_5a7a2972cd09_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《朝阳市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196b45203c35d48
原文节选
第二十条（节选）　对发现的问题，应当及时纠正、处理。
及时办理
-/
def check_5a7a2972cd09_20 : Rule := ⟨.time, "对发现的问题，", "及时", "纠正、处理"⟩
theorem rule_5a7a2972cd09_20 (e : Evidence) :
    review check_5a7a2972cd09_20 e = .complete ↔ fulfilled check_5a7a2972cd09_20 e :=
  complete_iff check_5a7a2972cd09_20 e
example : tests check_5a7a2972cd09_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《朝阳市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196b45203c35d48
原文节选
第二十八条（节选）　历史建筑有损毁危险，保护责任人不具备维护和修缮能力的，市、县（市）区人民政府应当及时采取保护措施；
及时办理
-/
def check_5a7a2972cd09_28 : Rule := ⟨.time, "历史建筑有损毁危险，保护责任人不具备维护和修缮能力的，市、县（市）区人民政府", "及时", "采取保护措施"⟩
theorem rule_5a7a2972cd09_28 (e : Evidence) :
    review check_5a7a2972cd09_28 e = .complete ↔ fulfilled check_5a7a2972cd09_28 e :=
  complete_iff check_5a7a2972cd09_28 e
example : tests check_5a7a2972cd09_28 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《朝阳市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01943f7ab1384c68
原文节选
第三十四条（节选）　供热设施发生故障不能正常供热，需要停热八小时以上的，供热单位应当及时通知热用户，
及时办理
-/
def check_61d3247671f5_34 : Rule := ⟨.time, "供热设施发生故障不能正常供热，需要停热八小时以上的，供热单位", "及时", "通知热用户"⟩
theorem rule_61d3247671f5_34 (e : Evidence) :
    review check_61d3247671f5_34 e = .complete ↔ fulfilled check_61d3247671f5_34 e :=
  complete_iff check_61d3247671f5_34 e
example : tests check_61d3247671f5_34 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《朝阳市城市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801814b8df7fa4972
原文节选
第二十三条（节选）　实行政府定价的经营性公共停车场，夜间应当免费向社会开放，
免费办理
-/
def check_5464e99e9e12_23 : Rule := ⟨.free, "实行政府定价的经营性公共停车场，夜间", "免费", "向社会开放"⟩
theorem rule_5464e99e9e12_23 (e : Evidence) :
    review check_5464e99e9e12_23 e = .complete ↔ fulfilled check_5464e99e9e12_23 e :=
  complete_iff check_5464e99e9e12_23 e
example : tests check_5464e99e9e12_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《朝阳市城市绿化管理规定》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101710fb5acd513f3
原文节选
第十一条（节选）　城市绿化行政主管部门应当会同规划、自然资源等部门对绿地进行普查和登记造册，
会同办理
-/
def check_b64c880e607e_11 : Rule := ⟨.joint, "城市绿化行政主管部门", "会同规划、自然资源等部门", "对绿地进行普查和登记造册"⟩
theorem rule_b64c880e607e_11 (e : Evidence) :
    review check_b64c880e607e_11 e = .complete ↔ fulfilled check_b64c880e607e_11 e :=
  complete_iff check_b64c880e607e_11 e
example : tests check_b64c880e607e_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《朝阳市城市绿化管理规定》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101710fb5acd513f3
原文节选
第十五条（节选）　确实无法避让的，相关单位在设计、施工前，应当会同城市绿化行政主管部门确定保护措施。
会同办理
-/
def check_b64c880e607e_15 : Rule := ⟨.joint, "确实无法避让的，相关单位在设计、施工前，", "会同城市绿化行政主管部门", "确定保护措施"⟩
theorem rule_b64c880e607e_15 (e : Evidence) :
    review check_b64c880e607e_15 e = .complete ↔ fulfilled check_b64c880e607e_15 e :=
  complete_iff check_b64c880e607e_15 e
example : tests check_b64c880e607e_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《朝阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01847a12edb72ef0
原文节选
第二十二条（节选）　市、县（市）区精神文明建设工作机构应当定期对本行政区域内文明促进工作进行评估，
周期办理
-/
def check_7584c1216666_22 : Rule := ⟨.period, "市、县（市）区精神文明建设工作机构", "定期", "对本行政区域内文明促进工作进行评估"⟩
theorem rule_7584c1216666_22 (e : Evidence) :
    review check_7584c1216666_22 e = .complete ↔ fulfilled check_7584c1216666_22 e :=
  complete_iff check_7584c1216666_22 e
example : tests check_7584c1216666_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《朝阳市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019ba0b3d2875491
原文节选
第二十六条（节选）　车站、机场、商场、学校、医院以及旅游景点等公共场所的管理单位应当及时通过电子显示屏、广播等设施，
及时办理
-/
def check_5f9258328499_26 : Rule := ⟨.time, "车站、机场、商场、学校、医院以及旅游景点等公共场所的管理单位", "及时", "通过电子显示屏、广播等设施"⟩
theorem rule_5f9258328499_26 (e : Evidence) :
    review check_5f9258328499_26 e = .complete ↔ fulfilled check_5f9258328499_26 e :=
  complete_iff check_5f9258328499_26 e
example : tests check_5f9258328499_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《朝阳市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0bda8ef6a7dd8
原文节选
第三十一条（节选）　接到举报的部门应当及时处理并向投诉举报人反馈处理结果。
及时办理
-/
def check_56f412c2b1ac_31 : Rule := ⟨.time, "接到举报的部门", "及时", "处理并向投诉举报人反馈处理结果"⟩
theorem rule_56f412c2b1ac_31 (e : Evidence) :
    review check_56f412c2b1ac_31 e = .complete ↔ fulfilled check_56f412c2b1ac_31 e :=
  complete_iff check_56f412c2b1ac_31 e
example : tests check_56f412c2b1ac_31 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《朝阳市矿山生态修复条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c61ee223629ca
原文节选
第二十二条（节选）　市、县人民政府自然资源主管部门应当会同有关部门加强对矿山生态修复情况的日常监管。
会同办理
-/
def check_727bdd820ceb_22 : Rule := ⟨.joint, "市、县人民政府自然资源主管部门", "会同有关部门", "加强对矿山生态修复情况的日常监管"⟩
theorem rule_727bdd820ceb_22 (e : Evidence) :
    review check_727bdd820ceb_22 e = .complete ↔ fulfilled check_727bdd820ceb_22 e :=
  complete_iff check_727bdd820ceb_22 e
example : tests check_727bdd820ceb_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《朝阳市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0bdb1983c7b3a
原文节选
第十七条（节选）　市公共信用信息共享平台应当及时接收公共信用信息提供单位报送的信息，
及时办理
-/
def check_a432044acb04_17 : Rule := ⟨.time, "市公共信用信息共享平台", "及时", "接收公共信用信息提供单位报送的信息"⟩
theorem rule_a432044acb04_17 (e : Evidence) :
    review check_a432044acb04_17 e = .complete ↔ fulfilled check_a432044acb04_17 e :=
  complete_iff check_a432044acb04_17 e
example : tests check_a432044acb04_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
