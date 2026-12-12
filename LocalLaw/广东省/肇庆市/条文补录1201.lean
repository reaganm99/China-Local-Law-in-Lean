import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《肇庆市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965c91b766785e
原文节选
第三十四条（节选）　市、县（市、区）人民政府应当及时明确新产业、新业态的行政监管部门和监管工作职责。
及时办理
-/
def check_6712f5221ae7_34 : Rule := ⟨.time, "市、县（市、区）人民政府", "及时", "明确新产业、新业态的行政监管部门和监管工作职责"⟩
theorem rule_6712f5221ae7_34 (e : Evidence) :
    review check_6712f5221ae7_34 e = .complete ↔ fulfilled check_6712f5221ae7_34 e :=
  complete_iff check_6712f5221ae7_34 e
example : tests check_6712f5221ae7_34 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《肇庆市供电设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f2c2042c0e5c
原文节选
第十四条（节选）　架空电力线路建设通过林地时，需要砍伐、清除林木的，应当按照法律、法规规定办理占用林地、林木采伐手续。
依指定依据办理
-/
def check_0ce5bdf6fc37_14 : Rule := ⟨.basis, "架空电力线路建设通过林地时，需要砍伐、清除林木的，", "按照法律、法规规定", "办理占用林地、林木采伐手续"⟩
theorem rule_0ce5bdf6fc37_14 (e : Evidence) :
    review check_0ce5bdf6fc37_14 e = .complete ↔ fulfilled check_0ce5bdf6fc37_14 e :=
  complete_iff check_0ce5bdf6fc37_14 e
example : tests check_0ce5bdf6fc37_14 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《肇庆市供电设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f2c2042c0e5c
原文节选
第二十一条（节选）　供电企业、电力用户应当定期对安全保护装置进行维护，
周期办理
-/
def check_0ce5bdf6fc37_21 : Rule := ⟨.period, "供电企业、电力用户", "定期", "对安全保护装置进行维护"⟩
theorem rule_0ce5bdf6fc37_21 (e : Evidence) :
    review check_0ce5bdf6fc37_21 e = .complete ↔ fulfilled check_0ce5bdf6fc37_21 e :=
  complete_iff check_0ce5bdf6fc37_21 e
example : tests check_0ce5bdf6fc37_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《肇庆市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001921ce284495380
原文节选
第十四条（节选）　县（市、区）人民政府民政部门应当会同相关部门对养老服务设施运营机构的日常运作、人员资质、服务能力、财务状况、诚信情况、被服务对象评价结果等进行检查、考核。
会同办理
-/
def check_f491f052fffd_14 : Rule := ⟨.joint, "县（市、区）人民政府民政部门", "会同相关部门", "对养老服务设施运营机构的日常运作、人员资质、服务能力、财务状况、诚信情况、被服务对象评价结果等进行检查、考核"⟩
theorem rule_f491f052fffd_14 (e : Evidence) :
    review check_f491f052fffd_14 e = .complete ↔ fulfilled check_f491f052fffd_14 e :=
  complete_iff check_f491f052fffd_14 e
example : tests check_f491f052fffd_14 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《肇庆市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001921ce284495380
原文节选
第二十三条（节选）　市、县（市、区）人民政府民政部门应当会同市场监督管理等部门建立养老助餐服务质量评价和监督体系，
会同办理
-/
def check_f491f052fffd_23 : Rule := ⟨.joint, "市、县（市、区）人民政府民政部门", "会同市场监督管理等部门", "建立养老助餐服务质量评价和监督体系"⟩
theorem rule_f491f052fffd_23 (e : Evidence) :
    review check_f491f052fffd_23 e = .complete ↔ fulfilled check_f491f052fffd_23 e :=
  complete_iff check_f491f052fffd_23 e
example : tests check_f491f052fffd_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《肇庆市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7604ab9f1027
原文节选
第十八条（节选）　县（市、区）人民政府住房和城乡建设主管部门应当会同有关部门加强村民住房建设的技术指导和建筑安全与住房质量的监管指导。
会同办理
-/
def check_2049b3595901_18 : Rule := ⟨.joint, "县（市、区）人民政府住房和城乡建设主管部门", "会同有关部门", "加强村民住房建设的技术指导和建筑安全与住房质量的监管指导"⟩
theorem rule_2049b3595901_18 (e : Evidence) :
    review check_2049b3595901_18 e = .complete ↔ fulfilled check_2049b3595901_18 e :=
  complete_iff check_2049b3595901_18 e
example : tests check_2049b3595901_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《肇庆市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7604ab9f1027
原文节选
第十九条（节选）　市、县（市、区）人民政府住房和城乡建设主管部门应当会同工会等单位加强对乡村建设工匠培训和管理，
会同办理
-/
def check_2049b3595901_19 : Rule := ⟨.joint, "市、县（市、区）人民政府住房和城乡建设主管部门", "会同工会等单位", "加强对乡村建设工匠培训和管理"⟩
theorem rule_2049b3595901_19 (e : Evidence) :
    review check_2049b3595901_19 e = .complete ↔ fulfilled check_2049b3595901_19 e :=
  complete_iff check_2049b3595901_19 e
example : tests check_2049b3595901_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《肇庆市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7604ab9f1027
原文节选
第三十一条（节选）　市、县（市、区）人民政府农村污水处理主管部门应当会同发展和改革、自然资源、水利、农业、住房和城乡建设等有关部门编制排水与污水处理设施规划，
会同办理
-/
def check_2049b3595901_31 : Rule := ⟨.joint, "市、县（市、区）人民政府农村污水处理主管部门", "会同发展和改革、自然资源、水利、农业、住房和城乡建设等有关部门", "编制排水与污水处理设施规划"⟩
theorem rule_2049b3595901_31 (e : Evidence) :
    review check_2049b3595901_31 e = .complete ↔ fulfilled check_2049b3595901_31 e :=
  complete_iff check_2049b3595901_31 e
example : tests check_2049b3595901_31 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《肇庆市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7604ab9f1027
原文节选
第三十八条（节选）　县（市、区）住房和城乡建设主管部门应当会同文化旅游主管部门根据普查登记结果，
会同办理
-/
def check_2049b3595901_38 : Rule := ⟨.joint, "县（市、区）住房和城乡建设主管部门", "会同文化旅游主管部门", "根据普查登记结果"⟩
theorem rule_2049b3595901_38 (e : Evidence) :
    review check_2049b3595901_38 e = .complete ↔ fulfilled check_2049b3595901_38 e :=
  complete_iff check_2049b3595901_38 e
example : tests check_2049b3595901_38 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《肇庆市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184365e7a091c66
原文节选
第二十一条（节选）　城市绿地应当定期进行养护，
周期办理
-/
def check_6d9a4a2ff15a_21 : Rule := ⟨.period, "城市绿地", "定期", "进行养护"⟩
theorem rule_6d9a4a2ff15a_21 (e : Evidence) :
    review check_6d9a4a2ff15a_21 e = .complete ↔ fulfilled check_6d9a4a2ff15a_21 e :=
  complete_iff check_6d9a4a2ff15a_21 e
example : tests check_6d9a4a2ff15a_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《肇庆市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184365e7a091c66
原文节选
第三十九条（节选）　化粪池应当定期维护、疏通、清掏，
周期办理
-/
def check_6d9a4a2ff15a_39 : Rule := ⟨.period, "化粪池", "定期", "维护、疏通、清掏"⟩
theorem rule_6d9a4a2ff15a_39 (e : Evidence) :
    review check_6d9a4a2ff15a_39 e = .complete ↔ fulfilled check_6d9a4a2ff15a_39 e :=
  complete_iff check_6d9a4a2ff15a_39 e
example : tests check_6d9a4a2ff15a_39 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《肇庆市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a2067d7e6e4966
原文节选
第三十七条（节选）　市、县（市、区）人民政府环境卫生主管部门应当会同相关管理部门建立应急机制，
会同办理
-/
def check_6b16d6615c3e_37 : Rule := ⟨.joint, "市、县（市、区）人民政府环境卫生主管部门", "会同相关管理部门", "建立应急机制"⟩
theorem rule_6b16d6615c3e_37 (e : Evidence) :
    review check_6b16d6615c3e_37 e = .complete ↔ fulfilled check_6b16d6615c3e_37 e :=
  complete_iff check_6b16d6615c3e_37 e
example : tests check_6b16d6615c3e_37 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《肇庆市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a2067d7e6e4966
原文节选
第三十九条（节选）　市、县（市、区）人民政府环境卫生主管部门应当向社会公布举报和投诉电话、信箱和电子邮件地址，
社会公开
-/
def check_6b16d6615c3e_39 : Rule := ⟨.publicNotice, "市、县（市、区）人民政府环境卫生主管部门", "向社会", "公布举报和投诉电话、信箱和电子邮件地址"⟩
theorem rule_6b16d6615c3e_39 (e : Evidence) :
    review check_6b16d6615c3e_39 e = .complete ↔ fulfilled check_6b16d6615c3e_39 e :=
  complete_iff check_6b16d6615c3e_39 e
example : tests check_6b16d6615c3e_39 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《肇庆市暴雨灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a75fcc6447af6
原文节选
第十五条（节选）　单位和个人发现可能存在暴雨灾害隐患的，应当及时向所在地县（市、区）人民政府相关职能部门报告，
及时办理
-/
def check_05738ec084b0_15 : Rule := ⟨.time, "单位和个人发现可能存在暴雨灾害隐患的，", "及时", "向所在地县（市、区）人民政府相关职能部门报告"⟩
theorem rule_05738ec084b0_15 (e : Evidence) :
    review check_05738ec084b0_15 e = .complete ↔ fulfilled check_05738ec084b0_15 e :=
  complete_iff check_05738ec084b0_15 e
example : tests check_05738ec084b0_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《肇庆市暴雨灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a75fcc6447af6
原文节选
第十六条（节选）　住房城乡建设部门应当会同有关部门对辖区内地下空间的排水防涝工作定期开展检查。
会同办理
-/
def check_05738ec084b0_16 : Rule := ⟨.joint, "住房城乡建设部门", "会同有关部门", "对辖区内地下空间的排水防涝工作定期开展检查"⟩
theorem rule_05738ec084b0_16 (e : Evidence) :
    review check_05738ec084b0_16 e = .complete ↔ fulfilled check_05738ec084b0_16 e :=
  complete_iff check_05738ec084b0_16 e
example : tests check_05738ec084b0_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《肇庆市暴雨灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a75fcc6447af6
原文节选
第三十六条（节选）　当发生突发性、小范围、超强度、极端性暴雨灾害险情或灾情时，在暴雨灾害预警发布前或者应急响应启动前，灾害发生地的乡镇人民政府、街道办事处应当立即组织开展先期处置工作并报告所在地三防指挥机构。
立即办理
-/
def check_05738ec084b0_36 : Rule := ⟨.time, "当发生突发性、小范围、超强度、极端性暴雨灾害险情或灾情时，在暴雨灾害预警发布前或者应急响应启动前，灾害发生地的乡镇人民政府、街道办事处", "立即", "组织开展先期处置工作并报告所在地三防指挥机构"⟩
theorem rule_05738ec084b0_36 (e : Evidence) :
    review check_05738ec084b0_36 e = .complete ↔ fulfilled check_05738ec084b0_36 e :=
  complete_iff check_05738ec084b0_36 e
example : tests check_05738ec084b0_36 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《肇庆市暴雨灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a75fcc6447af6
原文节选
第三十七条（节选）　旅游景区和游乐场所的管理机构或者经营单位收到暴雨灾害预警信息后，应当及时向游客发布灾害风险提示，
及时办理
-/
def check_05738ec084b0_37 : Rule := ⟨.time, "旅游景区和游乐场所的管理机构或者经营单位收到暴雨灾害预警信息后，", "及时", "向游客发布灾害风险提示"⟩
theorem rule_05738ec084b0_37 (e : Evidence) :
    review check_05738ec084b0_37 e = .complete ↔ fulfilled check_05738ec084b0_37 e :=
  complete_iff check_05738ec084b0_37 e
example : tests check_05738ec084b0_37 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《肇庆市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed376773c7323
原文节选
第十五条（节选）　过渡期间，市、县（市、区）燃气主管部门应当每年组织相关部门或者委托有资质的第三方对辖区内的气化站、瓶组站开展安全评估，
逐年办理
-/
def check_bffdb70d1a41_15 : Rule := ⟨.period, "过渡期间，市、县（市、区）燃气主管部门", "每年", "组织相关部门或者委托有资质的第三方对辖区内的气化站、瓶组站开展安全评估"⟩
theorem rule_bffdb70d1a41_15 (e : Evidence) :
    review check_bffdb70d1a41_15 e = .complete ↔ fulfilled check_bffdb70d1a41_15 e :=
  complete_iff check_bffdb70d1a41_15 e
example : tests check_bffdb70d1a41_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
