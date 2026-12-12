import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《中国（广东）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f226017df0554
原文节选
第六十六条（节选）　片区管理机构、驻片区机构和有关部门应当及时主动提供信息，
及时办理
-/
def check_15853e7aa7af_66 : Rule := ⟨.time, "片区管理机构、驻片区机构和有关部门", "及时", "主动提供信息"⟩
theorem rule_15853e7aa7af_66 (e : Evidence) :
    review check_15853e7aa7af_66 e = .complete ↔ fulfilled check_15853e7aa7af_66 e :=
  complete_iff check_15853e7aa7af_66 e
example : tests check_15853e7aa7af_66 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广东省专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284734dd064a
原文节选
第三十条（节选）　对决定受理的案件应当及时组织调查并将处理结果告知举报、投诉人，
及时办理
-/
def check_b2edb1bc5388_30 : Rule := ⟨.time, "对决定受理的案件", "及时", "组织调查并将处理结果告知举报、投诉人"⟩
theorem rule_b2edb1bc5388_30 (e : Evidence) :
    review check_b2edb1bc5388_30 e = .complete ↔ fulfilled check_b2edb1bc5388_30 e :=
  complete_iff check_b2edb1bc5388_30 e
example : tests check_b2edb1bc5388_30 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广东省专利条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a4905d1390435
原文节选
第二十二条（节选）　实施单位应当按照国家规定向专利权人支付使用费。
依指定依据办理
-/
def check_507b1c70ffe5_22 : Rule := ⟨.basis, "实施单位", "按照国家规定", "向专利权人支付使用费"⟩
theorem rule_507b1c70ffe5_22 (e : Evidence) :
    review check_507b1c70ffe5_22 e = .complete ↔ fulfilled check_507b1c70ffe5_22 e :=
  complete_iff check_507b1c70ffe5_22 e
example : tests check_507b1c70ffe5_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广东省专利条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a4905d1390435
原文节选
第三十一条（节选）　被请求人或者有关人员应当如实回答询问，
如实提供
-/
def check_507b1c70ffe5_31 : Rule := ⟨.truthful, "被请求人或者有关人员", "如实", "回答询问"⟩
theorem rule_507b1c70ffe5_31 (e : Evidence) :
    review check_507b1c70ffe5_31 e = .complete ↔ fulfilled check_507b1c70ffe5_31 e :=
  complete_iff check_507b1c70ffe5_31 e
example : tests check_507b1c70ffe5_31 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广东省专利条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a4905d1390435
原文节选
第四十七条（节选）　对决定受理的，应当及时组织调查并将处理结果告知举报人、投诉人，
及时办理
-/
def check_507b1c70ffe5_47 : Rule := ⟨.time, "对决定受理的，", "及时", "组织调查并将处理结果告知举报人、投诉人"⟩
theorem rule_507b1c70ffe5_47 (e : Evidence) :
    review check_507b1c70ffe5_47 e = .complete ↔ fulfilled check_507b1c70ffe5_47 e :=
  complete_iff check_507b1c70ffe5_47 e
example : tests check_507b1c70ffe5_47 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广东省中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b771d4e7926d5
原文节选
第十九条（节选）　省人民政府[相关行业主管部门应当按照国家规定开展药用野生动植物的定期普查、]{.mark}动态监测，
依指定依据办理
-/
def check_a5727a6fbf98_19 : Rule := ⟨.basis, "省人民政府[相关行业主管部门", "按照国家规定", "开展药用野生动植物的定期普查、]{.mark}动态监测"⟩
theorem rule_a5727a6fbf98_19 (e : Evidence) :
    review check_a5727a6fbf98_19 e = .complete ↔ fulfilled check_a5727a6fbf98_19 e :=
  complete_iff check_a5727a6fbf98_19 e
example : tests check_a5727a6fbf98_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广东省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d8df970d1
原文节选
第十七条（节选）　乡镇行政区域关系人民群众切身利益、社会普遍关注的重要工作的推进情况、重大突发事件处理情况，有关国家机关应当及时向乡镇人民代表大会及主席团报告。
及时办理
-/
def check_771f7932214d_17 : Rule := ⟨.time, "乡镇行政区域关系人民群众切身利益、社会普遍关注的重要工作的推进情况、重大突发事件处理情况，有关国家机关", "及时", "向乡镇人民代表大会及主席团报告"⟩
theorem rule_771f7932214d_17 (e : Evidence) :
    review check_771f7932214d_17 e = .complete ↔ fulfilled check_771f7932214d_17 e :=
  complete_iff check_771f7932214d_17 e
example : tests check_771f7932214d_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广东省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d8df970d1
原文节选
第四十一条（节选）　乡镇人民代表大会代表，如果被逮捕、受刑事审判或者被采取法律规定的其他限制人身自由的措施，执行机关应当立即报告乡镇人民代表大会。
立即办理
-/
def check_771f7932214d_41 : Rule := ⟨.time, "乡镇人民代表大会代表，如果被逮捕、受刑事审判或者被采取法律规定的其他限制人身自由的措施，执行机关", "立即", "报告乡镇人民代表大会"⟩
theorem rule_771f7932214d_41 (e : Evidence) :
    review check_771f7932214d_41 e = .complete ↔ fulfilled check_771f7932214d_41 e :=
  complete_iff check_771f7932214d_41 e
example : tests check_771f7932214d_41 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广东省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818774f54101878ce3207024fb
原文节选
第十条（节选）　分组会议审议过程中有重大意见分歧或者其他重要情况的，召集人应当及时向秘书长报告。
及时办理
-/
def check_b244498400a5_10 : Rule := ⟨.time, "分组会议审议过程中有重大意见分歧或者其他重要情况的，召集人", "及时", "向秘书长报告"⟩
theorem rule_b244498400a5_10 (e : Evidence) :
    review check_b244498400a5_10 e = .complete ↔ fulfilled check_b244498400a5_10 e :=
  complete_iff check_b244498400a5_10 e
example : tests check_b244498400a5_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广东省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ee173276a5fc5
原文节选
第二十六条（节选）　有关专门委员会的审议意见应当及时印发会议。
及时办理
-/
def check_716516e12e56_26 : Rule := ⟨.time, "有关专门委员会的审议意见", "及时", "印发会议"⟩
theorem rule_716516e12e56_26 (e : Evidence) :
    review check_716516e12e56_26 e = .complete ↔ fulfilled check_716516e12e56_26 e :=
  complete_iff check_716516e12e56_26 e
example : tests check_716516e12e56_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广东省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ee173276a5fc5
原文节选
第三十四条（节选）　有关专门委员会的审查意见应当及时印发会议。
及时办理
-/
def check_716516e12e56_34 : Rule := ⟨.time, "有关专门委员会的审查意见", "及时", "印发会议"⟩
theorem rule_716516e12e56_34 (e : Evidence) :
    review check_716516e12e56_34 e = .complete ↔ fulfilled check_716516e12e56_34 e :=
  complete_iff check_716516e12e56_34 e
example : tests check_716516e12e56_34 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广东省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ee173276a5fc5
原文节选
第六十五条（节选）　省人民代表大会通过的地方性法规、决议、决定以及相关报告，发布的公告，应当及时在《南方日报》刊载。
及时办理
-/
def check_716516e12e56_65 : Rule := ⟨.time, "省人民代表大会通过的地方性法规、决议、决定以及相关报告，发布的公告，", "及时", "在《南方日报》刊载"⟩
theorem rule_716516e12e56_65 (e : Evidence) :
    review check_716516e12e56_65 e = .complete ↔ fulfilled check_716516e12e56_65 e :=
  complete_iff check_716516e12e56_65 e
example : tests check_716516e12e56_65 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广东省供用电条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e825371e5
原文节选
第十二条（节选）　住宅区因供电能力不足需要增加或者变更公用供电设施用地的，由新增用电需求方提供用地并征求供电企业意见后，供电企业应当按照国家和省有关规定报城乡规划等部门批准。
依指定依据办理
-/
def check_ee428110763c_12 : Rule := ⟨.basis, "住宅区因供电能力不足需要增加或者变更公用供电设施用地的，由新增用电需求方提供用地并征求供电企业意见后，供电企业", "按照国家和省有关规定", "报城乡规划等部门批准"⟩
theorem rule_ee428110763c_12 (e : Evidence) :
    review check_ee428110763c_12 e = .complete ↔ fulfilled check_ee428110763c_12 e :=
  complete_iff check_ee428110763c_12 e
example : tests check_ee428110763c_12 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广东省供用电条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e825371e5
原文节选
第三十七条（节选）　对能源消耗超过国家和地区规定的单位产品能耗限额标准的企业，应当按照有关规定实行差别电价或者惩罚性电价。
依指定依据办理
-/
def check_ee428110763c_37 : Rule := ⟨.basis, "对能源消耗超过国家和地区规定的单位产品能耗限额标准的企业，", "按照有关规定", "实行差别电价或者惩罚性电价"⟩
theorem rule_ee428110763c_37 (e : Evidence) :
    review check_ee428110763c_37 e = .complete ↔ fulfilled check_ee428110763c_37 e :=
  complete_iff check_ee428110763c_37 e
example : tests check_ee428110763c_37 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广东省促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec461599e2002
原文节选
第十一条（节选）　行政机关和法律、法规授权的具有管理公共事务职能的组织制定市场准入、产业发展、招商引资、招标投标、政府采购、经营行为规范、资质标准等涉及中小企业经济活动的规章、规范性文件和其他政策措施，应当按照国家和省有关规定进行公平竞争审查，
依指定依据办理
-/
def check_319a5831a2b3_11 : Rule := ⟨.basis, "行政机关和法律、法规授权的具有管理公共事务职能的组织制定市场准入、产业发展、招商引资、招标投标、政府采购、经营行为规范、资质标准等涉及中小企业经济活动的规章、规范性文件和其他政策措施，", "按照国家和省有关规定", "进行公平竞争审查"⟩
theorem rule_319a5831a2b3_11 (e : Evidence) :
    review check_319a5831a2b3_11 e = .complete ↔ fulfilled check_319a5831a2b3_11 e :=
  complete_iff check_319a5831a2b3_11 e
example : tests check_319a5831a2b3_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广东省促进港澳青年在粤港澳大湾区内地九市就业创业条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501915507419e07c1
原文节选
第十九条（节选）　横琴粤澳深度合作区、前海深港现代服务业合作区、广州南沙应当按照国家规定建立港澳创业就业试验区，
依指定依据办理
-/
def check_7f7d8a5744a6_19 : Rule := ⟨.basis, "横琴粤澳深度合作区、前海深港现代服务业合作区、广州南沙", "按照国家规定", "建立港澳创业就业试验区"⟩
theorem rule_7f7d8a5744a6_19 (e : Evidence) :
    review check_7f7d8a5744a6_19 e = .complete ↔ fulfilled check_7f7d8a5744a6_19 e :=
  complete_iff check_7f7d8a5744a6_19 e
example : tests check_7f7d8a5744a6_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广东省促进粤港澳大湾区海上搜寻救助合作条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed3684356205a
原文节选
第八条（节选）　因特殊情况不能参与搜救合作的，应当及时回复并说明理由。
及时办理
-/
def check_336f6937fc80_8 : Rule := ⟨.time, "因特殊情况不能参与搜救合作的，", "及时", "回复并说明理由"⟩
theorem rule_336f6937fc80_8 (e : Evidence) :
    review check_336f6937fc80_8 e = .complete ↔ fulfilled check_336f6937fc80_8 e :=
  complete_iff check_336f6937fc80_8 e
example : tests check_336f6937fc80_8 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广东省促进粤港澳大湾区海上搜寻救助合作条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed3684356205a
原文节选
第十三条（节选）　港澳飞行器参与本省水域海上搜救行动的，省海上搜救中心应当及时通报空中交通管理机构、民用航空管理部门；
及时办理
-/
def check_336f6937fc80_13 : Rule := ⟨.time, "港澳飞行器参与本省水域海上搜救行动的，省海上搜救中心", "及时", "通报空中交通管理机构、民用航空管理部门"⟩
theorem rule_336f6937fc80_13 (e : Evidence) :
    review check_336f6937fc80_13 e = .complete ↔ fulfilled check_336f6937fc80_13 e :=
  complete_iff check_336f6937fc80_13 e
example : tests check_336f6937fc80_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广东省公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c5d2c313532d3
原文节选
第七条（节选）　公路建设项目应当按照国家有关规定实行法人负责制度、招标投标制度、工程监理制度、合同管理制度、市场准入管理制度和工程质量、工程造价监督管理制度。
依指定依据办理
-/
def check_98c9515980b5_7 : Rule := ⟨.basis, "公路建设项目", "按照国家有关规定", "实行法人负责制度、招标投标制度、工程监理制度、合同管理制度、市场准入管理制度和工程质量、工程造价监督管理制度"⟩
theorem rule_98c9515980b5_7 (e : Evidence) :
    review check_98c9515980b5_7 e = .complete ↔ fulfilled check_98c9515980b5_7 e :=
  complete_iff check_98c9515980b5_7 e
example : tests check_98c9515980b5_7 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广东省公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c5d2c313532d3
原文节选
第二十九条（节选）　公路管理机构应当按照路产管理权限加强对公路标志、标线的监督管理，
依指定依据办理
-/
def check_98c9515980b5_29 : Rule := ⟨.basis, "公路管理机构", "按照路产管理权限", "加强对公路标志、标线的监督管理"⟩
theorem rule_98c9515980b5_29 (e : Evidence) :
    review check_98c9515980b5_29 e = .complete ↔ fulfilled check_98c9515980b5_29 e :=
  complete_iff check_98c9515980b5_29 e
example : tests check_98c9515980b5_29 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广东省养老服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167f90762126a4a
原文节选
第十条（节选）　地级以上市、县（市、区）人民政府民政部门应当会同有关部门编制养老服务设施专项规划，
会同办理
-/
def check_5097f06455cc_10 : Rule := ⟨.joint, "地级以上市、县（市、区）人民政府民政部门", "会同有关部门", "编制养老服务设施专项规划"⟩
theorem rule_5097f06455cc_10 (e : Evidence) :
    review check_5097f06455cc_10 e = .complete ↔ fulfilled check_5097f06455cc_10 e :=
  complete_iff check_5097f06455cc_10 e
example : tests check_5097f06455cc_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广东省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a4905d0c1738f
原文节选
第六条（节选）　县级以上农业机械化主管部门应当定期将产品目录通过公告栏、网上发布等方式公布。
周期办理
-/
def check_4180d4cc159d_6 : Rule := ⟨.period, "县级以上农业机械化主管部门", "定期", "将产品目录通过公告栏、网上发布等方式公布"⟩
theorem rule_4180d4cc159d_6 (e : Evidence) :
    review check_4180d4cc159d_6 e = .complete ↔ fulfilled check_4180d4cc159d_6 e :=
  complete_iff check_4180d4cc159d_6 e
example : tests check_4180d4cc159d_6 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广东省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a4905d0c1738f
原文节选
第十二条（节选）　维修质量不合格的，维修者应当免费重新修理；
免费办理
-/
def check_4180d4cc159d_12 : Rule := ⟨.free, "维修质量不合格的，维修者", "免费", "重新修理"⟩
theorem rule_4180d4cc159d_12 (e : Evidence) :
    review check_4180d4cc159d_12 e = .complete ↔ fulfilled check_4180d4cc159d_12 e :=
  complete_iff check_4180d4cc159d_12 e
example : tests check_4180d4cc159d_12 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广东省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a4905d0c1738f
原文节选
第二十条（节选）　农业机械作业过程中造成人身伤亡或者财产损失事故的，驾驶、操作人员必须立即停止农业机械运行，
立即办理
-/
def check_4180d4cc159d_20 : Rule := ⟨.time, "农业机械作业过程中造成人身伤亡或者财产损失事故的，驾驶、操作人员", "立即", "停止农业机械运行"⟩
theorem rule_4180d4cc159d_20 (e : Evidence) :
    review check_4180d4cc159d_20 e = .complete ↔ fulfilled check_4180d4cc159d_20 e :=
  complete_iff check_4180d4cc159d_20 e
example : tests check_4180d4cc159d_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广东省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a4905d0c1738f
原文节选
第二十一条（节选）　农业机械化主管部门接到农业机械事故报告后，应当立即派员赶赴现场，
立即办理
-/
def check_4180d4cc159d_21 : Rule := ⟨.time, "农业机械化主管部门接到农业机械事故报告后，", "立即", "派员赶赴现场"⟩
theorem rule_4180d4cc159d_21 (e : Evidence) :
    review check_4180d4cc159d_21 e = .complete ↔ fulfilled check_4180d4cc159d_21 e :=
  complete_iff check_4180d4cc159d_21 e
example : tests check_4180d4cc159d_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广东省制造业高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d7003018d73181204133c
原文节选
第四十一条（节选）　省人民政府工业和信息化主管部门、政务服务和数据管理部门应当会同有关部门建立制造业信息平台，
会同办理
-/
def check_6c2d48c4bdde_41 : Rule := ⟨.joint, "省人民政府工业和信息化主管部门、政务服务和数据管理部门", "会同有关部门", "建立制造业信息平台"⟩
theorem rule_6c2d48c4bdde_41 (e : Evidence) :
    review check_6c2d48c4bdde_41 e = .complete ↔ fulfilled check_6c2d48c4bdde_41 e :=
  complete_iff check_6c2d48c4bdde_41 e
example : tests check_6c2d48c4bdde_41 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广东省化妆品安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a2a78a45700c1
原文节选
第十一条（节选）　特殊用途化妆品应当按照国家规定进行注册并取得批准文号。
依指定依据办理
-/
def check_da649505dfcc_11 : Rule := ⟨.basis, "特殊用途化妆品", "按照国家规定", "进行注册并取得批准文号"⟩
theorem rule_da649505dfcc_11 (e : Evidence) :
    review check_da649505dfcc_11 e = .complete ↔ fulfilled check_da649505dfcc_11 e :=
  complete_iff check_da649505dfcc_11 e
example : tests check_da649505dfcc_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广东省化妆品安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a2a78a45700c1
原文节选
第四十一条（节选）　化妆品生产者发现其生产的化妆品存在质量缺陷或者其他原因可能危害人体健康的，应当立即停止生产，
立即办理
-/
def check_da649505dfcc_41 : Rule := ⟨.time, "化妆品生产者发现其生产的化妆品存在质量缺陷或者其他原因可能危害人体健康的，", "立即", "停止生产"⟩
theorem rule_da649505dfcc_41 (e : Evidence) :
    review check_da649505dfcc_41 e = .complete ↔ fulfilled check_da649505dfcc_41 e :=
  complete_iff check_da649505dfcc_41 e
example : tests check_da649505dfcc_41 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广东省化妆品安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a2a78a45700c1
原文节选
第四十八条（节选）　化妆品生产经营者应当立即采取措施进行整改，
立即办理
-/
def check_da649505dfcc_48 : Rule := ⟨.time, "化妆品生产经营者", "立即", "采取措施进行整改"⟩
theorem rule_da649505dfcc_48 (e : Evidence) :
    review check_da649505dfcc_48 e = .complete ↔ fulfilled check_da649505dfcc_48 e :=
  complete_iff check_da649505dfcc_48 e
example : tests check_da649505dfcc_48 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广东省医疗废物管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ceddc30eca
原文节选
第十三条（节选）　运送工具须有明显的医疗废物警示性标志，使用后应当及时进行清洁和消毒。
及时办理
-/
def check_2ea226a6781a_13 : Rule := ⟨.time, "运送工具须有明显的医疗废物警示性标志，使用后", "及时", "进行清洁和消毒"⟩
theorem rule_2ea226a6781a_13 (e : Evidence) :
    review check_2ea226a6781a_13 e = .complete ↔ fulfilled check_2ea226a6781a_13 e :=
  complete_iff check_2ea226a6781a_13 e
example : tests check_2ea226a6781a_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广东省医疗废物管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ceddc30eca
原文节选
第十四条（节选）　运送医疗废物发生意外情况，导致医疗废物流失、泄漏、扩散的，运送人员必须立即向所在单位报告，
立即办理
-/
def check_2ea226a6781a_14 : Rule := ⟨.time, "运送医疗废物发生意外情况，导致医疗废物流失、泄漏、扩散的，运送人员", "立即", "向所在单位报告"⟩
theorem rule_2ea226a6781a_14 (e : Evidence) :
    review check_2ea226a6781a_14 e = .complete ↔ fulfilled check_2ea226a6781a_14 e :=
  complete_iff check_2ea226a6781a_14 e
example : tests check_2ea226a6781a_14 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广东省华侨捐赠兴办公益事业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019155098e3a07e0
原文节选
第七条（节选）　受赠人应当如实告知捐赠人，
如实提供
-/
def check_6653551a691d_7 : Rule := ⟨.truthful, "受赠人", "如实", "告知捐赠人"⟩
theorem rule_6653551a691d_7 (e : Evidence) :
    review check_6653551a691d_7 e = .complete ↔ fulfilled check_6653551a691d_7 e :=
  complete_iff check_6653551a691d_7 e
example : tests check_6653551a691d_7 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广东省华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e2525019b6960b9f43ccc
原文节选
第二十九条（节选）　受赠人应当及时告知捐赠人有关使用和管理情况，
及时办理
-/
def check_09e86461a432_29 : Rule := ⟨.time, "受赠人", "及时", "告知捐赠人有关使用和管理情况"⟩
theorem rule_09e86461a432_29 (e : Evidence) :
    review check_09e86461a432_29 e = .complete ↔ fulfilled check_09e86461a432_29 e :=
  complete_iff check_09e86461a432_29 e
example : tests check_09e86461a432_29 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广东省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760195fac543303ff9
原文节选
第二十五条（节选）　地级以上市、县级保护主管部门应当会同文物主管部门开展历史文化名城、名镇、名村以及历史文化街区、历史地段、历史建筑相关历史文化资源的数字化信息采集和测绘建档工作，
会同办理
-/
def check_4d2c208bd80d_25 : Rule := ⟨.joint, "地级以上市、县级保护主管部门", "会同文物主管部门", "开展历史文化名城、名镇、名村以及历史文化街区、历史地段、历史建筑相关历史文化资源的数字化信息采集和测绘建档工作"⟩
theorem rule_4d2c208bd80d_25 (e : Evidence) :
    review check_4d2c208bd80d_25 e = .complete ↔ fulfilled check_4d2c208bd80d_25 e :=
  complete_iff check_4d2c208bd80d_25 e
example : tests check_4d2c208bd80d_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广东省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760195fac543303ff9
原文节选
第三十一条（节选）　历史文化名城、名镇、名村以及历史文化街区、历史地段、历史建筑遭受灾害造成重大损失、发生或者可能发生危及安全的突发事件时，县级人民政府及其应急管理、消防救援、保护主管部门应当及时采取应急措施，
及时办理
-/
def check_4d2c208bd80d_31 : Rule := ⟨.time, "历史文化名城、名镇、名村以及历史文化街区、历史地段、历史建筑遭受灾害造成重大损失、发生或者可能发生危及安全的突发事件时，县级人民政府及其应急管理、消防救援、保护主管部门", "及时", "采取应急措施"⟩
theorem rule_4d2c208bd80d_31 (e : Evidence) :
    review check_4d2c208bd80d_31 e = .complete ↔ fulfilled check_4d2c208bd80d_31 e :=
  complete_iff check_4d2c208bd80d_31 e
example : tests check_4d2c208bd80d_31 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广东省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760195fac543303ff9
原文节选
第四十条（节选）　地级以上市、县级保护主管部门应当会同文物主管部门建立健全历史文化名城、名镇、名村以及历史文化街区、历史地段、历史建筑保护的巡查管理工作机制，
会同办理
-/
def check_4d2c208bd80d_40 : Rule := ⟨.joint, "地级以上市、县级保护主管部门", "会同文物主管部门", "建立健全历史文化名城、名镇、名村以及历史文化街区、历史地段、历史建筑保护的巡查管理工作机制"⟩
theorem rule_4d2c208bd80d_40 (e : Evidence) :
    review check_4d2c208bd80d_40 e = .complete ↔ fulfilled check_4d2c208bd80d_40 e :=
  complete_iff check_4d2c208bd80d_40 e
example : tests check_4d2c208bd80d_40 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广东省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760195fac543303ff9
原文节选
第四十二条（节选）　省人民政府住房城乡建设主管部门应当会同文物主管部门制定保护评估工作办法，
会同办理
-/
def check_4d2c208bd80d_42 : Rule := ⟨.joint, "省人民政府住房城乡建设主管部门", "会同文物主管部门", "制定保护评估工作办法"⟩
theorem rule_4d2c208bd80d_42 (e : Evidence) :
    review check_4d2c208bd80d_42 e = .complete ↔ fulfilled check_4d2c208bd80d_42 e :=
  complete_iff check_4d2c208bd80d_42 e
example : tests check_4d2c208bd80d_42 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广东省反走私综合治理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7db4e7e0ffe
原文节选
第十八条（节选）　有关执法部门发现不属于本部门管辖的走私行为或者线索，应当及时移送海关、海警机构或者公安机关依法处理；
及时办理
-/
def check_88046a98248f_18 : Rule := ⟨.time, "有关执法部门发现不属于本部门管辖的走私行为或者线索，", "及时", "移送海关、海警机构或者公安机关依法处理"⟩
theorem rule_88046a98248f_18 (e : Evidence) :
    review check_88046a98248f_18 e = .complete ↔ fulfilled check_88046a98248f_18 e :=
  complete_iff check_88046a98248f_18 e
example : tests check_88046a98248f_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广东省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191550208ce078e
原文节选
第三十一条（节选）　有关规范性文件被纠正或者撤销后，其他规范性文件存在相同问题的，制定机关应当及时修改或者废止。
及时办理
-/
def check_b392c501fc4c_31 : Rule := ⟨.time, "有关规范性文件被纠正或者撤销后，其他规范性文件存在相同问题的，制定机关", "及时", "修改或者废止"⟩
theorem rule_b392c501fc4c_31 (e : Evidence) :
    review check_b392c501fc4c_31 e = .complete ↔ fulfilled check_b392c501fc4c_31 e :=
  complete_iff check_b392c501fc4c_31 e
example : tests check_b392c501fc4c_31 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广东省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191550208ce078e
原文节选
第四十二条（节选）　县级以上人民代表大会常务委员会和制定机关应当按照省人民代表大会常务委员会有关规定使用规范性文件备案审查信息平台，
依指定依据办理
-/
def check_b392c501fc4c_42 : Rule := ⟨.basis, "县级以上人民代表大会常务委员会和制定机关", "按照省人民代表大会常务委员会有关规定", "使用规范性文件备案审查信息平台"⟩
theorem rule_b392c501fc4c_42 (e : Evidence) :
    review check_b392c501fc4c_42 e = .complete ↔ fulfilled check_b392c501fc4c_42 e :=
  complete_iff check_b392c501fc4c_42 e
example : tests check_b392c501fc4c_42 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广东省各级人民代表大会常务委员会讨论决定重大事项规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161289156234800
原文节选
第十七条（节选）　人大常委会应当每年向本级人民代表大会报告讨论、决定重大事项的工作情况。
逐年办理
-/
def check_5feec32a7dcd_17 : Rule := ⟨.period, "人大常委会", "每年", "向本级人民代表大会报告讨论、决定重大事项的工作情况"⟩
theorem rule_5feec32a7dcd_17 (e : Evidence) :
    review check_5feec32a7dcd_17 e = .complete ↔ fulfilled check_5feec32a7dcd_17 e :=
  complete_iff check_5feec32a7dcd_17 e
example : tests check_5feec32a7dcd_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广东省各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612846d5c605f2
原文节选
第六十条（节选）　主持选举的机构发现有破坏选举的行为或者收到对破坏选举行为的举报，应当及时依法调查处理；
及时办理
-/
def check_de57a38d7235_60 : Rule := ⟨.time, "主持选举的机构发现有破坏选举的行为或者收到对破坏选举行为的举报，", "及时", "依法调查处理"⟩
theorem rule_de57a38d7235_60 (e : Evidence) :
    review check_de57a38d7235_60 e = .complete ↔ fulfilled check_de57a38d7235_60 e :=
  complete_iff check_de57a38d7235_60 e
example : tests check_de57a38d7235_60 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广东省商品交易市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c9938da466568
原文节选
第十八条（节选）　经营者应当依照法律、法规和省人民政府的规定缴纳税、费。
依指定依据办理
-/
def check_a240eddbb710_18 : Rule := ⟨.basis, "经营者", "依照法律、法规和省人民政府的规定", "缴纳税、费"⟩
theorem rule_a240eddbb710_18 (e : Evidence) :
    review check_a240eddbb710_18 e = .complete ↔ fulfilled check_a240eddbb710_18 e :=
  complete_iff check_a240eddbb710_18 e
example : tests check_a240eddbb710_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广东省商品交易市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c9938da466568
原文节选
第三十三条（节选）　行政执法部门及其行政执法人员违法行使职权，使公民、法人和其他组织的合法权益受到损害的，应当按照《中华人民共和国国家赔偿法》的有关规定给予赔偿。
依指定依据办理
-/
def check_a240eddbb710_33 : Rule := ⟨.basis, "行政执法部门及其行政执法人员违法行使职权，使公民、法人和其他组织的合法权益受到损害的，", "按照《中华人民共和国国家赔偿法》的有关规定", "给予赔偿"⟩
theorem rule_a240eddbb710_33 (e : Evidence) :
    review check_a240eddbb710_33 e = .complete ↔ fulfilled check_a240eddbb710_33 e :=
  complete_iff check_a240eddbb710_33 e
example : tests check_a240eddbb710_33 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广东省商品房预售管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284216cf0198
原文节选
第十六条（节选）　对受理的投诉，应当及时处理并予答复。
及时办理
-/
def check_104061040fa4_16 : Rule := ⟨.time, "对受理的投诉，", "及时", "处理并予答复"⟩
theorem rule_104061040fa4_16 (e : Evidence) :
    review check_104061040fa4_16 e = .complete ↔ fulfilled check_104061040fa4_16 e :=
  complete_iff check_104061040fa4_16 e
example : tests check_104061040fa4_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广东省商品房预售管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284216cf0198
原文节选
第二十七条（节选）　商品房预售后，预售人应当定期向预购人通报商品房建设进展情况。
周期办理
-/
def check_104061040fa4_27 : Rule := ⟨.period, "商品房预售后，预售人", "定期", "向预购人通报商品房建设进展情况"⟩
theorem rule_104061040fa4_27 (e : Evidence) :
    review check_104061040fa4_27 e = .complete ↔ fulfilled check_104061040fa4_27 e :=
  complete_iff check_104061040fa4_27 e
example : tests check_104061040fa4_27 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广东省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018533f8502a3c2a
原文节选
第十五条（节选）　发生危险废物突发环境事件，产生污染的企业事业单位和其他生产经营者应当立即启动突发环境事件应急预案，
立即办理
-/
def check_1a1749b365d1_15 : Rule := ⟨.time, "发生危险废物突发环境事件，产生污染的企业事业单位和其他生产经营者", "立即", "启动突发环境事件应急预案"⟩
theorem rule_1a1749b365d1_15 (e : Evidence) :
    review check_1a1749b365d1_15 e = .complete ↔ fulfilled check_1a1749b365d1_15 e :=
  complete_iff check_1a1749b365d1_15 e
example : tests check_1a1749b365d1_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广东省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018533f8502a3c2a
原文节选
第四十六条（节选）　地级以上市[、县级]{.mark}人民政府价格主管部门应当会同生态环境、卫生健康等主管部门加强监控医疗废物处置成本，
会同办理
-/
def check_1a1749b365d1_46 : Rule := ⟨.joint, "地级以上市[、县级]{.mark}人民政府价格主管部门", "会同生态环境、卫生健康等主管部门", "加强监控医疗废物处置成本"⟩
theorem rule_1a1749b365d1_46 (e : Evidence) :
    review check_1a1749b365d1_46 e = .complete ↔ fulfilled check_1a1749b365d1_46 e :=
  complete_iff check_1a1749b365d1_46 e
example : tests check_1a1749b365d1_46 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广东省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37b0b2101ee0
原文节选
第一百一十四条（节选）　省人民代表大会及其常务委员会通过的地方性法规公布后，其文本以及草案的说明、审议结果报告等，应当及时在常务委员会公报、广东人大网以及《南方日报》上刊载。
及时办理
-/
def check_a9ef6a47ad76_114 : Rule := ⟨.time, "省人民代表大会及其常务委员会通过的地方性法规公布后，其文本以及草案的说明、审议结果报告等，", "及时", "在常务委员会公报、广东人大网以及《南方日报》上刊载"⟩
theorem rule_a9ef6a47ad76_114 (e : Evidence) :
    review check_a9ef6a47ad76_114 e = .complete ↔ fulfilled check_a9ef6a47ad76_114 e :=
  complete_iff check_a9ef6a47ad76_114 e
example : tests check_a9ef6a47ad76_114 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广东省城乡生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a210adf2910bf0
原文节选
第四十七条（节选）　生活垃圾处理单位应当向社会公开本单位排放的主要污染物名称、排放方式、排放浓度和总量、超标排放情况，
社会公开
-/
def check_f58a6e422c0b_47 : Rule := ⟨.publicNotice, "生活垃圾处理单位", "向社会", "公开本单位排放的主要污染物名称、排放方式、排放浓度和总量、超标排放情况"⟩
theorem rule_f58a6e422c0b_47 (e : Evidence) :
    review check_f58a6e422c0b_47 e = .complete ↔ fulfilled check_f58a6e422c0b_47 e :=
  complete_iff check_f58a6e422c0b_47 e
example : tests check_f58a6e422c0b_47 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广东省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb799c2b1a
原文节选
第四十九条（节选）　城乡规划主管部门应当免费向村民提供具有地方特点和乡村特色的住宅设计图件。
免费办理
-/
def check_af315c3996bd_49 : Rule := ⟨.free, "城乡规划主管部门", "免费", "向村民提供具有地方特点和乡村特色的住宅设计图件"⟩
theorem rule_af315c3996bd_49 (e : Evidence) :
    review check_af315c3996bd_49 e = .complete ↔ fulfilled check_af315c3996bd_49 e :=
  complete_iff check_af315c3996bd_49 e
example : tests check_af315c3996bd_49 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广东省城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c5d21c55931da
原文节选
第十四条（节选）　对政府投资的城市绿化工程，城市绿化主管部门应当会同相关部门对设计方案的用地、用水、技术措施等进行合理性评价，
会同办理
-/
def check_1048d414593e_14 : Rule := ⟨.joint, "对政府投资的城市绿化工程，城市绿化主管部门", "会同相关部门", "对设计方案的用地、用水、技术措施等进行合理性评价"⟩
theorem rule_1048d414593e_14 (e : Evidence) :
    review check_1048d414593e_14 e = .complete ↔ fulfilled check_1048d414593e_14 e :=
  complete_iff check_1048d414593e_14 e
example : tests check_1048d414593e_14 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广东省基本农田保护区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284fdc440faa
原文节选
第十一条（节选）　经依法批准占用基本农田保护区内的耕地的单位，应当依照《中华人民共和国耕地占用税暂行条例》的规定缴纳耕地占用税，
依指定依据办理
-/
def check_7d307a6cf9f1_11 : Rule := ⟨.basis, "经依法批准占用基本农田保护区内的耕地的单位，", "依照《中华人民共和国耕地占用税暂行条例》的规定", "缴纳耕地占用税"⟩
theorem rule_7d307a6cf9f1_11 (e : Evidence) :
    review check_7d307a6cf9f1_11 e = .complete ↔ fulfilled check_7d307a6cf9f1_11 e :=
  complete_iff check_7d307a6cf9f1_11 e
example : tests check_7d307a6cf9f1_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广东省基本农田保护区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284fdc440faa
原文节选
第十六条（节选）　县级人民政府农业行政主管部门应当会同土地行政主管部门组织有关农村集体经济组织或者村民委员会评定基本农田地力等级，
会同办理
-/
def check_7d307a6cf9f1_16 : Rule := ⟨.joint, "县级人民政府农业行政主管部门", "会同土地行政主管部门", "组织有关农村集体经济组织或者村民委员会评定基本农田地力等级"⟩
theorem rule_7d307a6cf9f1_16 (e : Evidence) :
    review check_7d307a6cf9f1_16 e = .complete ↔ fulfilled check_7d307a6cf9f1_16 e :=
  complete_iff check_7d307a6cf9f1_16 e
example : tests check_7d307a6cf9f1_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广东省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a21098d5353a21
原文节选
第九条（节选）　未达到国家大气环境质量标准地区所在地级以上市、县级人民政府应当及时编制大气环境质量限期达标规划，
及时办理
-/
def check_2365ca7868c5_9 : Rule := ⟨.time, "未达到国家大气环境质量标准地区所在地级以上市、县级人民政府", "及时", "编制大气环境质量限期达标规划"⟩
theorem rule_2365ca7868c5_9 (e : Evidence) :
    review check_2365ca7868c5_9 e = .complete ↔ fulfilled check_2365ca7868c5_9 e :=
  complete_iff check_2365ca7868c5_9 e
example : tests check_2365ca7868c5_9 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广东省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a21098d5353a21
原文节选
第四十五条（节选）　船舶在海港港区内使用焚烧炉、进行驱气等作业应当按照国家有关规定向海事管理机构报告并如实记录。
依指定依据办理
-/
def check_2365ca7868c5_45 : Rule := ⟨.basis, "船舶在海港港区内使用焚烧炉、进行驱气等作业", "按照国家有关规定", "向海事管理机构报告并如实记录"⟩
theorem rule_2365ca7868c5_45 (e : Evidence) :
    review check_2365ca7868c5_45 e = .complete ↔ fulfilled check_2365ca7868c5_45 e :=
  complete_iff check_2365ca7868c5_45 e
example : tests check_2365ca7868c5_45 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广东省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a21098d5353a21
原文节选
第四十六条（节选）　进入国家划定的船舶大气污染物排放控制区内的船舶，应当按照国家和省的有关规定使用低硫燃油或者采取使用清洁能源、尾气后处理等与使用低硫燃油等效的替代措施。
依指定依据办理
-/
def check_2365ca7868c5_46 : Rule := ⟨.basis, "进入国家划定的船舶大气污染物排放控制区内的船舶，", "按照国家和省的有关规定", "使用低硫燃油或者采取使用清洁能源、尾气后处理等与使用低硫燃油等效的替代措施"⟩
theorem rule_2365ca7868c5_46 (e : Evidence) :
    review check_2365ca7868c5_46 e = .complete ↔ fulfilled check_2365ca7868c5_46 e :=
  complete_iff check_2365ca7868c5_46 e
example : tests check_2365ca7868c5_46 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广东省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a21098d5353a21
原文节选
第六十四条（节选）　地级以上市建设可能对相邻行政区域大气环境质量产生重大影响的项目，应当及时通报有关信息，
及时办理
-/
def check_2365ca7868c5_64 : Rule := ⟨.time, "地级以上市建设可能对相邻行政区域大气环境质量产生重大影响的项目，", "及时", "通报有关信息"⟩
theorem rule_2365ca7868c5_64 (e : Evidence) :
    review check_2365ca7868c5_64 e = .complete ↔ fulfilled check_2365ca7868c5_64 e :=
  complete_iff check_2365ca7868c5_64 e
example : tests check_2365ca7868c5_64 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广东省学校安全条例》
https://flk.npc.gov.cn/detail?id=ff80808172082b32017217885fdd0a5a
原文节选
第十一条（节选）　发生学校安全事故，出现影响或者可能影响社会稳定、扰乱社会秩序的虚假信息或者不完整信息的，县级以上人民政府及其有关部门和学校应当及时采取措施予以澄清。
及时办理
-/
def check_1f6be3fb7d81_11 : Rule := ⟨.time, "发生学校安全事故，出现影响或者可能影响社会稳定、扰乱社会秩序的虚假信息或者不完整信息的，县级以上人民政府及其有关部门和学校", "及时", "采取措施予以澄清"⟩
theorem rule_1f6be3fb7d81_11 (e : Evidence) :
    review check_1f6be3fb7d81_11 e = .complete ↔ fulfilled check_1f6be3fb7d81_11 e :=
  complete_iff check_1f6be3fb7d81_11 e
example : tests check_1f6be3fb7d81_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广东省学校安全条例》
https://flk.npc.gov.cn/detail?id=ff80808172082b32017217885fdd0a5a
原文节选
第二十九条（节选）　学校要求到校处理的，学生监护人或者其他近亲属应当及时到达学校。
及时办理
-/
def check_1f6be3fb7d81_29 : Rule := ⟨.time, "学校要求到校处理的，学生监护人或者其他近亲属", "及时", "到达学校"⟩
theorem rule_1f6be3fb7d81_29 (e : Evidence) :
    review check_1f6be3fb7d81_29 e = .complete ↔ fulfilled check_1f6be3fb7d81_29 e :=
  complete_iff check_1f6be3fb7d81_29 e
example : tests check_1f6be3fb7d81_29 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广东省学校安全条例》
https://flk.npc.gov.cn/detail?id=ff80808172082b32017217885fdd0a5a
原文节选
第四十五条（节选）　学校发现校园周边安全区域存在重大安全隐患的，应当及时采取预防措施并向有关部门报告，
及时办理
-/
def check_1f6be3fb7d81_45 : Rule := ⟨.time, "学校发现校园周边安全区域存在重大安全隐患的，", "及时", "采取预防措施并向有关部门报告"⟩
theorem rule_1f6be3fb7d81_45 (e : Evidence) :
    review check_1f6be3fb7d81_45 e = .complete ↔ fulfilled check_1f6be3fb7d81_45 e :=
  complete_iff check_1f6be3fb7d81_45 e
example : tests check_1f6be3fb7d81_45 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广东省安全生产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128928ec4492d
原文节选
第二十四条（节选）　矿山、建筑施工、金属冶炼、机械制造、交通运输单位和危险物品生产、经营、储存等单位，应当按照国家有关规定参加安全生产责任保险。
依指定依据办理
-/
def check_030df7071791_24 : Rule := ⟨.basis, "矿山、建筑施工、金属冶炼、机械制造、交通运输单位和危险物品生产、经营、储存等单位，", "按照国家有关规定", "参加安全生产责任保险"⟩
theorem rule_030df7071791_24 (e : Evidence) :
    review check_030df7071791_24 e = .complete ↔ fulfilled check_030df7071791_24 e :=
  complete_iff check_030df7071791_24 e
example : tests check_030df7071791_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广东省安全生产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128928ec4492d
原文节选
第四十条（节选）　安全生产监督管理部门和其他监管部门接到举报后，应当及时组织核查，
及时办理
-/
def check_030df7071791_40 : Rule := ⟨.time, "安全生产监督管理部门和其他监管部门接到举报后，", "及时", "组织核查"⟩
theorem rule_030df7071791_40 (e : Evidence) :
    review check_030df7071791_40 e = .complete ↔ fulfilled check_030df7071791_40 e :=
  complete_iff check_030df7071791_40 e
example : tests check_030df7071791_40 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广东省实施《中华人民共和国人民调解法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e754b42680
原文节选
第三十一条（节选）　接受移送或者委托的人民调解委员会应当及时向移送或者委托的机关告知调解处理情况。
及时办理
-/
def check_7bba3c8420ee_31 : Rule := ⟨.time, "接受移送或者委托的人民调解委员会", "及时", "向移送或者委托的机关告知调解处理情况"⟩
theorem rule_7bba3c8420ee_31 (e : Evidence) :
    review check_7bba3c8420ee_31 e = .complete ↔ fulfilled check_7bba3c8420ee_31 e :=
  complete_iff check_7bba3c8420ee_31 e
example : tests check_7bba3c8420ee_31 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广东省实施《中华人民共和国价格法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a4905d06a042d
原文节选
第二十二条（节选）　政府价格主管部门应当向社会公开听证方案、定价成本监审结论及其依据、听证代表名单以及听证结果。
社会公开
-/
def check_a286ee24b324_22 : Rule := ⟨.publicNotice, "政府价格主管部门", "向社会", "公开听证方案、定价成本监审结论及其依据、听证代表名单以及听证结果"⟩
theorem rule_a286ee24b324_22 (e : Evidence) :
    review check_a286ee24b324_22 e = .complete ↔ fulfilled check_a286ee24b324_22 e :=
  complete_iff check_a286ee24b324_22 e
example : tests check_a286ee24b324_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广东省实施《中华人民共和国价格法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a4905d06a042d
原文节选
第二十五条（节选）　实行政府指导价、政府定价的商品或者服务，在一定时期内质量明显下降或者功能部分缺失的，政府价格主管部门和其他有定价权的管理部门应当及时采取临时降低价格措施，
及时办理
-/
def check_a286ee24b324_25 : Rule := ⟨.time, "实行政府指导价、政府定价的商品或者服务，在一定时期内质量明显下降或者功能部分缺失的，政府价格主管部门和其他有定价权的管理部门", "及时", "采取临时降低价格措施"⟩
theorem rule_a286ee24b324_25 (e : Evidence) :
    review check_a286ee24b324_25 e = .complete ↔ fulfilled check_a286ee24b324_25 e :=
  complete_iff check_a286ee24b324_25 e
example : tests check_a286ee24b324_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广东省实施《中华人民共和国价格法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a4905d06a042d
原文节选
第三十二条（节选）　价格监测定点单位和临时监测单位应当按照价格监测报告制度的规定报送价格监测资料，
依指定依据办理
-/
def check_a286ee24b324_32 : Rule := ⟨.basis, "价格监测定点单位和临时监测单位", "按照价格监测报告制度的规定", "报送价格监测资料"⟩
theorem rule_a286ee24b324_32 (e : Evidence) :
    review check_a286ee24b324_32 e = .complete ↔ fulfilled check_a286ee24b324_32 e :=
  complete_iff check_a286ee24b324_32 e
example : tests check_a286ee24b324_32 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广东省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b69489f713855
原文节选
第二十五条（节选）　县级以上的地方各级人民代表大会常务委员会和各级人民政府及其所属各部门、监察委员会、人民法院、人民检察院，应当及时向本级人民代表大会代表通报工作情况，
及时办理
-/
def check_50cc24033005_25 : Rule := ⟨.time, "县级以上的地方各级人民代表大会常务委员会和各级人民政府及其所属各部门、监察委员会、人民法院、人民检察院，", "及时", "向本级人民代表大会代表通报工作情况"⟩
theorem rule_50cc24033005_25 (e : Evidence) :
    review check_50cc24033005_25 e = .complete ↔ fulfilled check_50cc24033005_25 e :=
  complete_iff check_50cc24033005_25 e
example : tests check_50cc24033005_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广东省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b69489f713855
原文节选
第三十九条（节选）　县级以上的地方各级人民代表大会常务委员会对支持、纵容、包庇上述违法行为的组织和个人，应当及时责令有关部门依法查处。
及时办理
-/
def check_50cc24033005_39 : Rule := ⟨.time, "县级以上的地方各级人民代表大会常务委员会对支持、纵容、包庇上述违法行为的组织和个人，", "及时", "责令有关部门依法查处"⟩
theorem rule_50cc24033005_39 (e : Evidence) :
    review check_50cc24033005_39 e = .complete ↔ fulfilled check_50cc24033005_39 e :=
  complete_iff check_50cc24033005_39 e
example : tests check_50cc24033005_39 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广东省实施《中华人民共和国反家庭暴力法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017409e098d450d8
原文节选
第十五条（节选）　县级以上人民政府公安、民政、司法行政、教育、卫生健康等部门，以及人民法院、人民检察院、人民团体等单位应当定期组织相关工作人员开展反家庭暴力业务培训。
周期办理
-/
def check_ba712d508c39_15 : Rule := ⟨.period, "县级以上人民政府公安、民政、司法行政、教育、卫生健康等部门，以及人民法院、人民检察院、人民团体等单位", "定期", "组织相关工作人员开展反家庭暴力业务培训"⟩
theorem rule_ba712d508c39_15 (e : Evidence) :
    review check_ba712d508c39_15 e = .complete ↔ fulfilled check_ba712d508c39_15 e :=
  complete_iff check_ba712d508c39_15 e
example : tests check_ba712d508c39_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广东省实施《中华人民共和国反家庭暴力法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017409e098d450d8
原文节选
第二十六条（节选）　家庭暴力事实清楚，加害人拒不接受批评教育的，公安机关应当当场出具告诫书。
当场办理
-/
def check_ba712d508c39_26 : Rule := ⟨.time, "家庭暴力事实清楚，加害人拒不接受批评教育的，公安机关", "当场", "出具告诫书"⟩
theorem rule_ba712d508c39_26 (e : Evidence) :
    review check_ba712d508c39_26 e = .complete ↔ fulfilled check_ba712d508c39_26 e :=
  complete_iff check_ba712d508c39_26 e
example : tests check_ba712d508c39_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广东省实施《中华人民共和国反家庭暴力法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017409e098d450d8
原文节选
第二十八条（节选）　居民委员会、村民委员会、妇女联合会发现加害人违反告诫书再次实施家庭暴力的，应当及时向公安机关反映，
及时办理
-/
def check_ba712d508c39_28 : Rule := ⟨.time, "居民委员会、村民委员会、妇女联合会发现加害人违反告诫书再次实施家庭暴力的，", "及时", "向公安机关反映"⟩
theorem rule_ba712d508c39_28 (e : Evidence) :
    review check_ba712d508c39_28 e = .complete ↔ fulfilled check_ba712d508c39_28 e :=
  complete_iff check_ba712d508c39_28 e
example : tests check_ba712d508c39_28 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广东省实施《中华人民共和国反家庭暴力法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017409e098d450d8
原文节选
第三十五条（节选）　家事调查人员在调查过程中发现当事人实施家庭暴力的，应当及时向人民法院报告，
及时办理
-/
def check_ba712d508c39_35 : Rule := ⟨.time, "家事调查人员在调查过程中发现当事人实施家庭暴力的，", "及时", "向人民法院报告"⟩
theorem rule_ba712d508c39_35 (e : Evidence) :
    review check_ba712d508c39_35 e = .complete ↔ fulfilled check_ba712d508c39_35 e :=
  complete_iff check_ba712d508c39_35 e
example : tests check_ba712d508c39_35 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广东省实施《中华人民共和国台湾同胞投资保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ff63b7f73
原文节选
第二十五条（节选）　因特殊情况无法按时回复处理结果的，应当及时告知处理情况。
及时办理
-/
def check_96c1fcec6903_25 : Rule := ⟨.time, "因特殊情况无法按时回复处理结果的，", "及时", "告知处理情况"⟩
theorem rule_96c1fcec6903_25 (e : Evidence) :
    review check_96c1fcec6903_25 e = .complete ↔ fulfilled check_96c1fcec6903_25 e :=
  complete_iff check_96c1fcec6903_25 e
example : tests check_96c1fcec6903_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广东省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a48e47fe1722c
原文节选
第二十一条（节选）　发现可能侵害妇女权益的违法犯罪行为，应当及时向公安机关报告，
及时办理
-/
def check_085a7ebd5578_21 : Rule := ⟨.time, "发现可能侵害妇女权益的违法犯罪行为，", "及时", "向公安机关报告"⟩
theorem rule_085a7ebd5578_21 (e : Evidence) :
    review check_085a7ebd5578_21 e = .complete ↔ fulfilled check_085a7ebd5578_21 e :=
  complete_iff check_085a7ebd5578_21 e
example : tests check_085a7ebd5578_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广东省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a48e47fe1722c
原文节选
第二十四条（节选）　对从事接触职业病危害作业的女职工，用人单位应当按照国家有关规定组织上岗前、在岗期间和离岗时的职业健康检查。
依指定依据办理
-/
def check_085a7ebd5578_24 : Rule := ⟨.basis, "对从事接触职业病危害作业的女职工，用人单位", "按照国家有关规定", "组织上岗前、在岗期间和离岗时的职业健康检查"⟩
theorem rule_085a7ebd5578_24 (e : Evidence) :
    review check_085a7ebd5578_24 e = .complete ↔ fulfilled check_085a7ebd5578_24 e :=
  complete_iff check_085a7ebd5578_24 e
example : tests check_085a7ebd5578_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广东省实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e10a581feb
原文节选
第三十四条（节选）　用人单位聘用外国人，应当按照国家有关规定办理就业许可和外国人就业证，
依指定依据办理
-/
def check_2445601d2c54_34 : Rule := ⟨.basis, "用人单位聘用外国人，", "按照国家有关规定", "办理就业许可和外国人就业证"⟩
theorem rule_2445601d2c54_34 (e : Evidence) :
    review check_2445601d2c54_34 e = .complete ↔ fulfilled check_2445601d2c54_34 e :=
  complete_iff check_2445601d2c54_34 e
example : tests check_2445601d2c54_34 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广东省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c5d1e4fad31b8
原文节选
第十条（节选）　建立工会的用人单位应当及时向新职工告知入会方式。
及时办理
-/
def check_9aa041a76dfb_10 : Rule := ⟨.time, "建立工会的用人单位", "及时", "向新职工告知入会方式"⟩
theorem rule_9aa041a76dfb_10 (e : Evidence) :
    review check_9aa041a76dfb_10 e = .complete ↔ fulfilled check_9aa041a76dfb_10 e :=
  complete_iff check_9aa041a76dfb_10 e
example : tests check_9aa041a76dfb_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广东省实施《中华人民共和国律师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828f72b6bc9
原文节选
第三十五条（节选）　辩护律师发现犯罪嫌疑人、被告人无罪、罪轻、减轻或者免除处罚的证据材料，应当及时向办案机关提供。
及时办理
-/
def check_3f7309f9e04f_35 : Rule := ⟨.time, "辩护律师发现犯罪嫌疑人、被告人无罪、罪轻、减轻或者免除处罚的证据材料，", "及时", "向办案机关提供"⟩
theorem rule_3f7309f9e04f_35 (e : Evidence) :
    review check_3f7309f9e04f_35 e = .complete ↔ fulfilled check_3f7309f9e04f_35 e :=
  complete_iff check_3f7309f9e04f_35 e
example : tests check_3f7309f9e04f_35 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广东省实施《中华人民共和国律师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828f72b6bc9
原文节选
第三十九条（节选）　人民法院向当事人送达法律文书时，当事人已经委托律师的，应当及时向律师提供该文书的副本。
及时办理
-/
def check_3f7309f9e04f_39 : Rule := ⟨.time, "人民法院向当事人送达法律文书时，当事人已经委托律师的，", "及时", "向律师提供该文书的副本"⟩
theorem rule_3f7309f9e04f_39 (e : Evidence) :
    review check_3f7309f9e04f_39 e = .complete ↔ fulfilled check_3f7309f9e04f_39 e :=
  complete_iff check_3f7309f9e04f_39 e
example : tests check_3f7309f9e04f_39 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广东省实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f224ef41a03fe
原文节选
第三十五条（节选）　重大文物安全事故发生后，发生事故的单位应当立即采取措施，
立即办理
-/
def check_796684305ebc_35 : Rule := ⟨.time, "重大文物安全事故发生后，发生事故的单位", "立即", "采取措施"⟩
theorem rule_796684305ebc_35 (e : Evidence) :
    review check_796684305ebc_35 e = .complete ↔ fulfilled check_796684305ebc_35 e :=
  complete_iff check_796684305ebc_35 e
example : tests check_796684305ebc_35 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广东省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128401a4d7f99
原文节选
第十四条（节选）　属于村民小组集体所有的土地、企业和其他财产的经营管理以及公益事项的办理，由村民小组会议依照有关法律的规定讨论决定，所作决定及实施情况应当及时向本村民小组的村民公布。
及时办理
-/
def check_232e4e643036_14 : Rule := ⟨.time, "属于村民小组集体所有的土地、企业和其他财产的经营管理以及公益事项的办理，由村民小组会议依照有关法律的规定讨论决定，所作决定及实施情况", "及时", "向本村民小组的村民公布"⟩
theorem rule_232e4e643036_14 (e : Evidence) :
    review check_232e4e643036_14 e = .complete ↔ fulfilled check_232e4e643036_14 e :=
  complete_iff check_232e4e643036_14 e
example : tests check_232e4e643036_14 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广东省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128401a4d7f99
原文节选
第三十二条（节选）　工作目标执行情况应当每年公布一次，
逐年办理
-/
def check_232e4e643036_32 : Rule := ⟨.period, "工作目标执行情况", "每年", "公布一次"⟩
theorem rule_232e4e643036_32 (e : Evidence) :
    review check_232e4e643036_32 e = .complete ↔ fulfilled check_232e4e643036_32 e :=
  complete_iff check_232e4e643036_32 e
example : tests check_232e4e643036_32 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广东省实施《中华人民共和国消防法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101803bfff59559a0
原文节选
第二十二条（节选）　进行电焊、气焊等具有火灾危险的作业人员和自动消防系统的操作人员等按照国家规定需持证上岗的各类人员，应当定期参加后续消防安全培训。
周期办理
-/
def check_376e2d9f083a_22 : Rule := ⟨.period, "进行电焊、气焊等具有火灾危险的作业人员和自动消防系统的操作人员等按照国家规定需持证上岗的各类人员，", "定期", "参加后续消防安全培训"⟩
theorem rule_376e2d9f083a_22 (e : Evidence) :
    review check_376e2d9f083a_22 e = .complete ↔ fulfilled check_376e2d9f083a_22 e :=
  complete_iff check_376e2d9f083a_22 e
example : tests check_376e2d9f083a_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广东省实施《中华人民共和国消防法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101803bfff59559a0
原文节选
第三十九条（节选）　县级以上人民政府接到有关部门关于城乡消防安全布局、公共消防设施不符合消防安全要求或者本地区存在影响公共安全的重大火灾隐患的报告，应当及时核实情况，
及时办理
-/
def check_376e2d9f083a_39 : Rule := ⟨.time, "县级以上人民政府接到有关部门关于城乡消防安全布局、公共消防设施不符合消防安全要求或者本地区存在影响公共安全的重大火灾隐患的报告，", "及时", "核实情况"⟩
theorem rule_376e2d9f083a_39 (e : Evidence) :
    review check_376e2d9f083a_39 e = .complete ↔ fulfilled check_376e2d9f083a_39 e :=
  complete_iff check_376e2d9f083a_39 e
example : tests check_376e2d9f083a_39 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广东省实施珠江三角洲地区改革发展规划纲要保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f319f23300
原文节选
第十一条（节选）　珠江三角洲地区各级人民政府应当定期向上一级人民政府报告实施规划纲要工作进展情况，
周期办理
-/
def check_7ac62ae1d96d_11 : Rule := ⟨.period, "珠江三角洲地区各级人民政府", "定期", "向上一级人民政府报告实施规划纲要工作进展情况"⟩
theorem rule_7ac62ae1d96d_11 (e : Evidence) :
    review check_7ac62ae1d96d_11 e = .complete ↔ fulfilled check_7ac62ae1d96d_11 e :=
  complete_iff check_7ac62ae1d96d_11 e
example : tests check_7ac62ae1d96d_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广东省实施珠江三角洲地区改革发展规划纲要保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f319f23300
原文节选
第二十七条（节选）　珠江三角洲地区各级人民政府及其部门应当定期清理规范性文件，
周期办理
-/
def check_7ac62ae1d96d_27 : Rule := ⟨.period, "珠江三角洲地区各级人民政府及其部门", "定期", "清理规范性文件"⟩
theorem rule_7ac62ae1d96d_27 (e : Evidence) :
    review check_7ac62ae1d96d_27 e = .complete ↔ fulfilled check_7ac62ae1d96d_27 e :=
  complete_iff check_7ac62ae1d96d_27 e
example : tests check_7ac62ae1d96d_27 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广东省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760195fac2954b3fcd
原文节选
第二十三条（节选）　家庭教育指导机构以及社区家长学校、学校家长学校等家庭教育指导服务站点应当及时向有需求的家庭提供公益性家庭教育指导服务。
及时办理
-/
def check_b7f049e921a7_23 : Rule := ⟨.time, "家庭教育指导机构以及社区家长学校、学校家长学校等家庭教育指导服务站点", "及时", "向有需求的家庭提供公益性家庭教育指导服务"⟩
theorem rule_b7f049e921a7_23 (e : Evidence) :
    review check_b7f049e921a7_23 e = .complete ↔ fulfilled check_b7f049e921a7_23 e :=
  complete_iff check_b7f049e921a7_23 e
example : tests check_b7f049e921a7_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广东省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760195fac2954b3fcd
原文节选
第三十二条（节选）　图书馆、博物馆、文化馆、纪念馆、美术馆、科技馆、体育场馆、青少年宫、儿童活动中心等公共文化服务机构和爱国主义教育基地，每年应当定期开展公益性家庭教育宣传、家庭教育指导服务和实践活动，
周期办理
-/
def check_b7f049e921a7_32 : Rule := ⟨.period, "图书馆、博物馆、文化馆、纪念馆、美术馆、科技馆、体育场馆、青少年宫、儿童活动中心等公共文化服务机构和爱国主义教育基地，每年", "定期", "开展公益性家庭教育宣传、家庭教育指导服务和实践活动"⟩
theorem rule_b7f049e921a7_32 (e : Evidence) :
    review check_b7f049e921a7_32 e = .complete ↔ fulfilled check_b7f049e921a7_32 e :=
  complete_iff check_b7f049e921a7_32 e
example : tests check_b7f049e921a7_32 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广东省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760195fac2954b3fcd
原文节选
第三十九条（节选）　中小学校发现未成年学生严重违反校规校纪的，应当及时制止、管教，
及时办理
-/
def check_b7f049e921a7_39 : Rule := ⟨.time, "中小学校发现未成年学生严重违反校规校纪的，", "及时", "制止、管教"⟩
theorem rule_b7f049e921a7_39 (e : Evidence) :
    review check_b7f049e921a7_39 e = .complete ↔ fulfilled check_b7f049e921a7_39 e :=
  complete_iff check_b7f049e921a7_39 e
example : tests check_b7f049e921a7_39 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广东省岭南中药材保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194831aca724fcd
原文节选
第十九条（节选）　省人民政府中医药主管部门应当按照国家规定开展中药资源普查。
依指定依据办理
-/
def check_9a527fc6e3f4_19 : Rule := ⟨.basis, "省人民政府中医药主管部门", "按照国家规定", "开展中药资源普查"⟩
theorem rule_9a527fc6e3f4_19 (e : Evidence) :
    review check_9a527fc6e3f4_19 e = .complete ↔ fulfilled check_9a527fc6e3f4_19 e :=
  complete_iff check_9a527fc6e3f4_19 e
example : tests check_9a527fc6e3f4_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广东省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f406eb3412
原文节选
第七条（节选）　工会发现用人单位违章指挥、强令工人冒险作业，或者生产过程中发现明显重大事故隐患和职业危害，应当及时提出改正建议，
及时办理
-/
def check_b96782351f07_7 : Rule := ⟨.time, "工会发现用人单位违章指挥、强令工人冒险作业，或者生产过程中发现明显重大事故隐患和职业危害，", "及时", "提出改正建议"⟩
theorem rule_b96782351f07_7 (e : Evidence) :
    review check_b96782351f07_7 e = .complete ↔ fulfilled check_b96782351f07_7 e :=
  complete_iff check_b96782351f07_7 e
example : tests check_b96782351f07_7 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广东省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f406eb3412
原文节选
第十条（节选）　基层工会对所在用人单位发生的违反劳动法律、法规的行为，应当及时提出改进意见，
及时办理
-/
def check_b96782351f07_10 : Rule := ⟨.time, "基层工会对所在用人单位发生的违反劳动法律、法规的行为，", "及时", "提出改进意见"⟩
theorem rule_b96782351f07_10 (e : Evidence) :
    review check_b96782351f07_10 e = .complete ↔ fulfilled check_b96782351f07_10 e :=
  complete_iff check_b96782351f07_10 e
example : tests check_b96782351f07_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广东省工伤保险条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b457b5cc91dc6
原文节选
第三十七条（节选）　有关人员丧失领取待遇资格的，应当及时报告社会保险经办机构，
及时办理
-/
def check_bc79c915c2e6_37 : Rule := ⟨.time, "有关人员丧失领取待遇资格的，", "及时", "报告社会保险经办机构"⟩
theorem rule_bc79c915c2e6_37 (e : Evidence) :
    review check_bc79c915c2e6_37 e = .complete ↔ fulfilled check_bc79c915c2e6_37 e :=
  complete_iff check_bc79c915c2e6_37 e
example : tests check_bc79c915c2e6_37 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广东省市场监管条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca25a70017ca5d4e60c08c6
原文节选
第三十六条（节选）　各级人民政府及其有关部门在制定涉及市场主体经济活动的政策措施时应当按照国家相关规定进行公平竞争审查。
依指定依据办理
-/
def check_4dc9ee201108_36 : Rule := ⟨.basis, "各级人民政府及其有关部门在制定涉及市场主体经济活动的政策措施时", "按照国家相关规定", "进行公平竞争审查"⟩
theorem rule_4dc9ee201108_36 (e : Evidence) :
    review check_4dc9ee201108_36 e = .complete ↔ fulfilled check_4dc9ee201108_36 e :=
  complete_iff check_4dc9ee201108_36 e
example : tests check_4dc9ee201108_36 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广东省建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018533c077f11bb7
原文节选
第九条（节选）　建筑垃圾应当按照国家有关规定进行分类，
依指定依据办理
-/
def check_c9fd52e585b6_9 : Rule := ⟨.basis, "建筑垃圾", "按照国家有关规定", "进行分类"⟩
theorem rule_c9fd52e585b6_9 (e : Evidence) :
    review check_c9fd52e585b6_9 e = .complete ↔ fulfilled check_c9fd52e585b6_9 e :=
  complete_iff check_c9fd52e585b6_9 e
example : tests check_c9fd52e585b6_9 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广东省建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8f87054e733a
原文节选
第二十条（节选）　对施工过程中出现的质量缺陷，专业监理工程师应当及时下达监理工程师通知，
及时办理
-/
def check_fd2496bc8ea2_20 : Rule := ⟨.time, "对施工过程中出现的质量缺陷，专业监理工程师", "及时", "下达监理工程师通知"⟩
theorem rule_fd2496bc8ea2_20 (e : Evidence) :
    review check_fd2496bc8ea2_20 e = .complete ↔ fulfilled check_fd2496bc8ea2_20 e :=
  complete_iff check_fd2496bc8ea2_20 e
example : tests check_fd2496bc8ea2_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广东省征兵工作规定》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd21d108c6829
原文节选
第十六条（节选）　省人民政府征兵办公室应当会同省级公安机关制定征兵政治考核工作规范，
会同办理
-/
def check_6d95c28e5955_16 : Rule := ⟨.joint, "省人民政府征兵办公室", "会同省级公安机关", "制定征兵政治考核工作规范"⟩
theorem rule_6d95c28e5955_16 (e : Evidence) :
    review check_6d95c28e5955_16 e = .complete ↔ fulfilled check_6d95c28e5955_16 e :=
  complete_iff check_6d95c28e5955_16 e
example : tests check_6d95c28e5955_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广东省快递条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd217590b65d4
原文节选
第七条（节选）　邮政管理机构应当会同其他有关部门对快递经营企业在快递运营网络建设、快递业务融资等方面给予支持和政策优惠；
会同办理
-/
def check_cddbaa8c4725_7 : Rule := ⟨.joint, "邮政管理机构", "会同其他有关部门", "对快递经营企业在快递运营网络建设、快递业务融资等方面给予支持和政策优惠"⟩
theorem rule_cddbaa8c4725_7 (e : Evidence) :
    review check_cddbaa8c4725_7 e = .complete ↔ fulfilled check_cddbaa8c4725_7 e :=
  complete_iff check_cddbaa8c4725_7 e
example : tests check_cddbaa8c4725_7 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广东省快递条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd217590b65d4
原文节选
第三十一条（节选）　发生可能影响快递服务的特殊情况，应当立即启动应急预案并及时向社会发布服务提示信息。
立即办理
-/
def check_cddbaa8c4725_31 : Rule := ⟨.time, "发生可能影响快递服务的特殊情况，", "立即", "启动应急预案并及时向社会发布服务提示信息"⟩
theorem rule_cddbaa8c4725_31 (e : Evidence) :
    review check_cddbaa8c4725_31 e = .complete ↔ fulfilled check_cddbaa8c4725_31 e :=
  complete_iff check_cddbaa8c4725_31 e
example : tests check_cddbaa8c4725_31 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广东省快递条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd217590b65d4
原文节选
第四十一条（节选）　快递经营企业应当定期对快递服务车辆进行安全技术检验、维护和保养，
周期办理
-/
def check_cddbaa8c4725_41 : Rule := ⟨.period, "快递经营企业", "定期", "对快递服务车辆进行安全技术检验、维护和保养"⟩
theorem rule_cddbaa8c4725_41 (e : Evidence) :
    review check_cddbaa8c4725_41 e = .complete ↔ fulfilled check_cddbaa8c4725_41 e :=
  complete_iff check_cddbaa8c4725_41 e
example : tests check_cddbaa8c4725_41 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广东省房地产开发经营条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017660b8c6b97752
原文节选
第七条（节选）　组建房地产开发经营企业，应当按照相关规定办理工商、税务登记和申请领取开发资质证书。
依指定依据办理
-/
def check_b412aa7e86aa_7 : Rule := ⟨.basis, "组建房地产开发经营企业，", "按照相关规定", "办理工商、税务登记和申请领取开发资质证书"⟩
theorem rule_b412aa7e86aa_7 (e : Evidence) :
    review check_b412aa7e86aa_7 e = .complete ↔ fulfilled check_b412aa7e86aa_7 e :=
  complete_iff check_b412aa7e86aa_7 e
example : tests check_b412aa7e86aa_7 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广东省政务服务数字化条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c5d27703b1b96
原文节选
第二十七条（节选）　县级以上人民政府应当按照国家和省的规定公布在本地区依法施行的证明事项清单，
依指定依据办理
-/
def check_dfc53b17879f_27 : Rule := ⟨.basis, "县级以上人民政府", "按照国家和省的规定", "公布在本地区依法施行的证明事项清单"⟩
theorem rule_dfc53b17879f_27 (e : Evidence) :
    review check_dfc53b17879f_27 e = .complete ↔ fulfilled check_dfc53b17879f_27 e :=
  complete_iff check_dfc53b17879f_27 e
example : tests check_dfc53b17879f_27 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广东省散居少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0185055ab37e78eb
原文节选
第二十二条（节选）　国家机关、企事业单位的少数民族干部、职工参加本民族重大节日活动，有关单位应当按照国家有关规定给予假日，
依指定依据办理
-/
def check_6476eff2df5f_22 : Rule := ⟨.basis, "国家机关、企事业单位的少数民族干部、职工参加本民族重大节日活动，有关单位", "按照国家有关规定", "给予假日"⟩
theorem rule_6476eff2df5f_22 (e : Evidence) :
    review check_6476eff2df5f_22 e = .complete ↔ fulfilled check_6476eff2df5f_22 e :=
  complete_iff check_6476eff2df5f_22 e
example : tests check_6476eff2df5f_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广东省散居少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0185055ab37e78eb
原文节选
第二十六条（节选）　对为民族团结进步事业做出显著成绩的单位和个人，以及长期从事民族工作有显著成绩的个人，县级以上人民政府应当按照国家有关规定给予表彰奖励。
依指定依据办理
-/
def check_6476eff2df5f_26 : Rule := ⟨.basis, "对为民族团结进步事业做出显著成绩的单位和个人，以及长期从事民族工作有显著成绩的个人，县级以上人民政府", "按照国家有关规定", "给予表彰奖励"⟩
theorem rule_6476eff2df5f_26 (e : Evidence) :
    review check_6476eff2df5f_26 e = .complete ↔ fulfilled check_6476eff2df5f_26 e :=
  complete_iff check_6476eff2df5f_26 e
example : tests check_6476eff2df5f_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广东省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b935017b770ee7ce1e77
原文节选
第三十八条（节选）　国家机关以及法律、法规授权的具有管理公共事务职能的组织在依法履行职责、提供服务过程中产生或者获取的公共数据，应当按照国家和省的有关规定进行分类分级，
依指定依据办理
-/
def check_d52d99da2583_38 : Rule := ⟨.basis, "国家机关以及法律、法规授权的具有管理公共事务职能的组织在依法履行职责、提供服务过程中产生或者获取的公共数据，", "按照国家和省的有关规定", "进行分类分级"⟩
theorem rule_d52d99da2583_38 (e : Evidence) :
    review check_d52d99da2583_38 e = .complete ↔ fulfilled check_d52d99da2583_38 e :=
  complete_iff check_d52d99da2583_38 e
example : tests check_d52d99da2583_38 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广东省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b895017b7720c3764621
原文节选
第八条（节选）　县级以上人民政府及其有关部门、精神文明建设委员会及其办事机构应当按照国家和省的有关规定建立健全表彰奖励制度，
依指定依据办理
-/
def check_74e9b18dd9da_8 : Rule := ⟨.basis, "县级以上人民政府及其有关部门、精神文明建设委员会及其办事机构", "按照国家和省的有关规定", "建立健全表彰奖励制度"⟩
theorem rule_74e9b18dd9da_8 (e : Evidence) :
    review check_74e9b18dd9da_8 e = .complete ↔ fulfilled check_74e9b18dd9da_8 e :=
  complete_iff check_74e9b18dd9da_8 e
example : tests check_74e9b18dd9da_8 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广东省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b895017b7720c3764621
原文节选
第三十一条（节选）　机场、火车站、汽车站、地铁站、客运码头、高速公路服务区、政务大厅、医疗机构、大型商场、旅游景区、公园等公共场所，应当按照有关规定设置无障碍通道及引导标识，
依指定依据办理
-/
def check_74e9b18dd9da_31 : Rule := ⟨.basis, "机场、火车站、汽车站、地铁站、客运码头、高速公路服务区、政务大厅、医疗机构、大型商场、旅游景区、公园等公共场所，", "按照有关规定", "设置无障碍通道及引导标识"⟩
theorem rule_74e9b18dd9da_31 (e : Evidence) :
    review check_74e9b18dd9da_31 e = .complete ↔ fulfilled check_74e9b18dd9da_31 e :=
  complete_iff check_74e9b18dd9da_31 e
example : tests check_74e9b18dd9da_31 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广东省无线电管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e8253016a0a80a76170e7
原文节选
第十七条（节选）　民航、铁路、海事、广播电视、渔业、公众移动通信等设置、使用无线电台（站）较多的单位，应当定期自检本单位无线电台（站）的工作状态和设备技术指标，
周期办理
-/
def check_ef99b9ac4dbb_17 : Rule := ⟨.period, "民航、铁路、海事、广播电视、渔业、公众移动通信等设置、使用无线电台（站）较多的单位，", "定期", "自检本单位无线电台（站）的工作状态和设备技术指标"⟩
theorem rule_ef99b9ac4dbb_17 (e : Evidence) :
    review check_ef99b9ac4dbb_17 e = .complete ↔ fulfilled check_ef99b9ac4dbb_17 e :=
  complete_iff check_ef99b9ac4dbb_17 e
example : tests check_ef99b9ac4dbb_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广东省无线电管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e8253016a0a80a76170e7
原文节选
第二十四条（节选）　无线电监测机构应当定期对无线电发射设备进行分类检测并出具检测报告，
周期办理
-/
def check_ef99b9ac4dbb_24 : Rule := ⟨.period, "无线电监测机构", "定期", "对无线电发射设备进行分类检测并出具检测报告"⟩
theorem rule_ef99b9ac4dbb_24 (e : Evidence) :
    review check_ef99b9ac4dbb_24 e = .complete ↔ fulfilled check_ef99b9ac4dbb_24 e :=
  complete_iff check_ef99b9ac4dbb_24 e
example : tests check_ef99b9ac4dbb_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广东省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612843773f02f4
原文节选
第二十九条（节选）　突发事件发生后，学校、幼儿园、托儿所应当及时关心、安抚未成年人，
及时办理
-/
def check_a2efe1393b67_29 : Rule := ⟨.time, "突发事件发生后，学校、幼儿园、托儿所", "及时", "关心、安抚未成年人"⟩
theorem rule_a2efe1393b67_29 (e : Evidence) :
    review check_a2efe1393b67_29 e = .complete ↔ fulfilled check_a2efe1393b67_29 e :=
  complete_iff check_a2efe1393b67_29 e
example : tests check_a2efe1393b67_29 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广东省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819b5e1d61019b695b683c3819
原文节选
第六条（节选）　村民委员会每届任期五年，届满应当及时进行换届选举。
及时办理
-/
def check_d7af62f10d57_6 : Rule := ⟨.time, "村民委员会每届任期五年，届满", "及时", "进行换届选举"⟩
theorem rule_d7af62f10d57_6 (e : Evidence) :
    review check_d7af62f10d57_6 e = .complete ↔ fulfilled check_d7af62f10d57_6 e :=
  complete_iff check_d7af62f10d57_6 e
example : tests check_d7af62f10d57_6 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广东省林长制条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019299ce672850ab
原文节选
第十三条（节选）　各级林长应当定期开展巡查工作，
周期办理
-/
def check_bbca3833c592_13 : Rule := ⟨.period, "各级林长", "定期", "开展巡查工作"⟩
theorem rule_bbca3833c592_13 (e : Evidence) :
    review check_bbca3833c592_13 e = .complete ↔ fulfilled check_bbca3833c592_13 e :=
  complete_iff check_bbca3833c592_13 e
example : tests check_bbca3833c592_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广东省查处生产销售假冒伪劣商品违法行为条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c5d2c313032d2
原文节选
第十五条（节选）　监督管理部门对食品、药品、儿童用品以及其他涉及人体健康、生命安全的商品的日常监督管理信息，应当及时向社会公布。
及时办理
-/
def check_cc1bc7fc310f_15 : Rule := ⟨.time, "监督管理部门对食品、药品、儿童用品以及其他涉及人体健康、生命安全的商品的日常监督管理信息，", "及时", "向社会公布"⟩
theorem rule_cc1bc7fc310f_15 (e : Evidence) :
    review check_cc1bc7fc310f_15 e = .complete ↔ fulfilled check_cc1bc7fc310f_15 e :=
  complete_iff check_cc1bc7fc310f_15 e
example : tests check_cc1bc7fc310f_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广东省查处生产销售假冒伪劣商品违法行为条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c5d2c313032d2
原文节选
第四十六条（节选）　产品质量认证机构应当依照国家规定对准许使用认证标志的商品进行认证后的跟踪检查；
依指定依据办理
-/
def check_cc1bc7fc310f_46 : Rule := ⟨.basis, "产品质量认证机构", "依照国家规定", "对准许使用认证标志的商品进行认证后的跟踪检查"⟩
theorem rule_cc1bc7fc310f_46 (e : Evidence) :
    review check_cc1bc7fc310f_46 e = .complete ↔ fulfilled check_cc1bc7fc310f_46 e :=
  complete_iff check_cc1bc7fc310f_46 e
example : tests check_cc1bc7fc310f_46 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广东省查处生产销售假冒伪劣商品违法行为条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c5d2c313032d2
原文节选
第六十七条（节选）　监督管理部门及其执法人员违法行使职权，使公民、法人和其他组织的合法权益受到损害的，应当按照《中华人民共和国国家赔偿法》的有关规定给予赔偿。
依指定依据办理
-/
def check_cc1bc7fc310f_67 : Rule := ⟨.basis, "监督管理部门及其执法人员违法行使职权，使公民、法人和其他组织的合法权益受到损害的，", "按照《中华人民共和国国家赔偿法》的有关规定", "给予赔偿"⟩
theorem rule_cc1bc7fc310f_67 (e : Evidence) :
    review check_cc1bc7fc310f_67 e = .complete ↔ fulfilled check_cc1bc7fc310f_67 e :=
  complete_iff check_cc1bc7fc310f_67 e
example : tests check_cc1bc7fc310f_67 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广东省标准化条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017409d5239250b2
原文节选
第十四条（节选）　省人民政府标准化行政主管部门每年应当定期向社会公开征集地方标准立项建议。
周期办理
-/
def check_847b7b9ab5dc_14 : Rule := ⟨.period, "省人民政府标准化行政主管部门每年", "定期", "向社会公开征集地方标准立项建议"⟩
theorem rule_847b7b9ab5dc_14 (e : Evidence) :
    review check_847b7b9ab5dc_14 e = .complete ↔ fulfilled check_847b7b9ab5dc_14 e :=
  complete_iff check_847b7b9ab5dc_14 e
example : tests check_847b7b9ab5dc_14 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广东省档案条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284e29fa0cdb
原文节选
第十六条（节选）　从事公务的工作人员在履行公务中形成的档案，应当及时移交本单位档案机构或者档案工作人员集中管理，
及时办理
-/
def check_a0809deadbb0_16 : Rule := ⟨.time, "从事公务的工作人员在履行公务中形成的档案，", "及时", "移交本单位档案机构或者档案工作人员集中管理"⟩
theorem rule_a0809deadbb0_16 (e : Evidence) :
    review check_a0809deadbb0_16 e = .complete ↔ fulfilled check_a0809deadbb0_16 e :=
  complete_iff check_a0809deadbb0_16 e
example : tests check_a0809deadbb0_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广东省档案条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284e29fa0cdb
原文节选
第十八条（节选）　行政区划变动，国家机构设立、变更和撤销的，有关部门应当及时通知档案行政管理部门对档案作相应处理。
及时办理
-/
def check_a0809deadbb0_18 : Rule := ⟨.time, "行政区划变动，国家机构设立、变更和撤销的，有关部门", "及时", "通知档案行政管理部门对档案作相应处理"⟩
theorem rule_a0809deadbb0_18 (e : Evidence) :
    review check_a0809deadbb0_18 e = .complete ↔ fulfilled check_a0809deadbb0_18 e :=
  complete_iff check_a0809deadbb0_18 e
example : tests check_a0809deadbb0_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广东省档案条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284e29fa0cdb
原文节选
第十九条（节选）　综合档案馆对反映本地区的重大活动和重大事件的档案应当及时收集进馆，
及时办理
-/
def check_a0809deadbb0_19 : Rule := ⟨.time, "综合档案馆对反映本地区的重大活动和重大事件的档案", "及时", "收集进馆"⟩
theorem rule_a0809deadbb0_19 (e : Evidence) :
    review check_a0809deadbb0_19 e = .complete ↔ fulfilled check_a0809deadbb0_19 e :=
  complete_iff check_a0809deadbb0_19 e
example : tests check_a0809deadbb0_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广东省档案条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284e29fa0cdb
原文节选
第二十八条（节选）　档案馆和档案室应当按照国家有关规定对保管期限已满的档案进行鉴定和处理。
依指定依据办理
-/
def check_a0809deadbb0_28 : Rule := ⟨.basis, "档案馆和档案室", "按照国家有关规定", "对保管期限已满的档案进行鉴定和处理"⟩
theorem rule_a0809deadbb0_28 (e : Evidence) :
    review check_a0809deadbb0_28 e = .complete ↔ fulfilled check_a0809deadbb0_28 e :=
  complete_iff check_a0809deadbb0_28 e
example : tests check_a0809deadbb0_28 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广东省档案条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284e29fa0cdb
原文节选
第三十八条（节选）　专门档案馆、部门档案馆、企业事业单位档案馆以及其他档案机构，应当定期向本地区综合档案馆报送档案的电子目录。
周期办理
-/
def check_a0809deadbb0_38 : Rule := ⟨.period, "专门档案馆、部门档案馆、企业事业单位档案馆以及其他档案机构，", "定期", "向本地区综合档案馆报送档案的电子目录"⟩
theorem rule_a0809deadbb0_38 (e : Evidence) :
    review check_a0809deadbb0_38 e = .complete ↔ fulfilled check_a0809deadbb0_38 e :=
  complete_iff check_a0809deadbb0_38 e
example : tests check_a0809deadbb0_38 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广东省森林保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181889567210188c1f333ec3439
原文节选
第四十条（节选）　采伐林木的组织和个人应当按照采伐许可证的规定进行采伐，
依指定依据办理
-/
def check_3dc273cf44ae_40 : Rule := ⟨.basis, "采伐林木的组织和个人", "按照采伐许可证的规定", "进行采伐"⟩
theorem rule_3dc273cf44ae_40 (e : Evidence) :
    review check_3dc273cf44ae_40 e = .complete ↔ fulfilled check_3dc273cf44ae_40 e :=
  complete_iff check_3dc273cf44ae_40 e
example : tests check_3dc273cf44ae_40 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广东省森林防火条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca258e9017ca70bfdb90f7a
原文节选
第四十一条（节选）　森林火灾发生后，森林、林木、林地的经营单位和个人应当及时采取更新造林措施，
及时办理
-/
def check_c93d9065b1c4_41 : Rule := ⟨.time, "森林火灾发生后，森林、林木、林地的经营单位和个人", "及时", "采取更新造林措施"⟩
theorem rule_c93d9065b1c4_41 (e : Evidence) :
    review check_c93d9065b1c4_41 e = .complete ↔ fulfilled check_c93d9065b1c4_41 e :=
  complete_iff check_c93d9065b1c4_41 e
example : tests check_c93d9065b1c4_41 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广东省气象管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d778021673
原文节选
第十一条（节选）　气象主管机构所属台站临时发布的重大灾害性天气警报及其补充的或者订正的气象预报，应当及时向广播电台、电视台及其他广播单位提供，
及时办理
-/
def check_0a929c6257c0_11 : Rule := ⟨.time, "气象主管机构所属台站临时发布的重大灾害性天气警报及其补充的或者订正的气象预报，", "及时", "向广播电台、电视台及其他广播单位提供"⟩
theorem rule_0a929c6257c0_11 (e : Evidence) :
    review check_0a929c6257c0_11 e = .complete ↔ fulfilled check_0a929c6257c0_11 e :=
  complete_iff check_0a929c6257c0_11 e
example : tests check_0a929c6257c0_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广东省水产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec4bd27202430
原文节选
第十四条（节选）　水产品生产者应当定期监测养殖用水水质。
周期办理
-/
def check_60ca16bfb4cf_14 : Rule := ⟨.period, "水产品生产者", "定期", "监测养殖用水水质"⟩
theorem rule_60ca16bfb4cf_14 (e : Evidence) :
    review check_60ca16bfb4cf_14 e = .complete ↔ fulfilled check_60ca16bfb4cf_14 e :=
  complete_iff check_60ca16bfb4cf_14 e
example : tests check_60ca16bfb4cf_14 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广东省水文条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851baff1175
原文节选
第十三条（节选）　尚未确权的水文测站用地，当地人民政府应当按照有关法律、法规的规定进行确权划界，
依指定依据办理
-/
def check_a1b48d54ba55_13 : Rule := ⟨.basis, "尚未确权的水文测站用地，当地人民政府", "按照有关法律、法规的规定", "进行确权划界"⟩
theorem rule_a1b48d54ba55_13 (e : Evidence) :
    review check_a1b48d54ba55_13 e = .complete ↔ fulfilled check_a1b48d54ba55_13 e :=
  complete_iff check_a1b48d54ba55_13 e
example : tests check_a1b48d54ba55_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广东省河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c81208f18581d
原文节选
第二十条（节选）　河道采砂许可证有效期届满或者累计采砂达到河道采砂许可证规定控制总量的，河道采砂人应当立即停止采砂，
立即办理
-/
def check_bdb86caab565_20 : Rule := ⟨.time, "河道采砂许可证有效期届满或者累计采砂达到河道采砂许可证规定控制总量的，河道采砂人", "立即", "停止采砂"⟩
theorem rule_bdb86caab565_20 (e : Evidence) :
    review check_bdb86caab565_20 e = .complete ↔ fulfilled check_bdb86caab565_20 e :=
  complete_iff check_bdb86caab565_20 e
example : tests check_bdb86caab565_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广东省河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c81208f18581d
原文节选
第三十五条（节选）　县级以上人民政府水行政、交通运输主管部门在执法过程中，发现未持有合格的船舶检验证书、船舶登记证书、船员证书或者必要的航行资料从事采砂、运砂作业等行为的，应当及时向有管辖权的海事管理机构通报。
及时办理
-/
def check_bdb86caab565_35 : Rule := ⟨.time, "县级以上人民政府水行政、交通运输主管部门在执法过程中，发现未持有合格的船舶检验证书、船舶登记证书、船员证书或者必要的航行资料从事采砂、运砂作业等行为的，", "及时", "向有管辖权的海事管理机构通报"⟩
theorem rule_bdb86caab565_35 (e : Evidence) :
    review check_bdb86caab565_35 e = .complete ↔ fulfilled check_bdb86caab565_35 e :=
  complete_iff check_bdb86caab565_35 e
example : tests check_bdb86caab565_35 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广东省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f7a23b72a74f7
原文节选
第五十四条（节选）　人民法院、人民检察院、公安机关、行政复议机关、劳动人事争议仲裁机构和有关部门工作人员在办理案件或者相关事务过程中，应当及时告知当事人如果符合法律援助条件，
及时办理
-/
def check_722b769ff7dd_54 : Rule := ⟨.time, "人民法院、人民检察院、公安机关、行政复议机关、劳动人事争议仲裁机构和有关部门工作人员在办理案件或者相关事务过程中，", "及时", "告知当事人如果符合法律援助条件"⟩
theorem rule_722b769ff7dd_54 (e : Evidence) :
    review check_722b769ff7dd_54 e = .complete ↔ fulfilled check_722b769ff7dd_54 e :=
  complete_iff check_722b769ff7dd_54 e
example : tests check_722b769ff7dd_54 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广东省测绘条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842236201a6
原文节选
第二十五条（节选）　测绘项目应当按照国家的有关规定实行项目监理。
依指定依据办理
-/
def check_ba3a17fc959b_25 : Rule := ⟨.basis, "测绘项目", "按照国家的有关规定", "实行项目监理"⟩
theorem rule_ba3a17fc959b_25 (e : Evidence) :
    review check_ba3a17fc959b_25 e = .complete ↔ fulfilled check_ba3a17fc959b_25 e :=
  complete_iff check_ba3a17fc959b_25 e
example : tests check_ba3a17fc959b_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广东省测绘条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842236201a6
原文节选
第二十六条（节选）　用于测绘活动的测绘仪器设备，应当按照国家有关规定进行检定。
依指定依据办理
-/
def check_ba3a17fc959b_26 : Rule := ⟨.basis, "用于测绘活动的测绘仪器设备，", "按照国家有关规定", "进行检定"⟩
theorem rule_ba3a17fc959b_26 (e : Evidence) :
    review check_ba3a17fc959b_26 e = .complete ↔ fulfilled check_ba3a17fc959b_26 e :=
  complete_iff check_ba3a17fc959b_26 e
example : tests check_ba3a17fc959b_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广东省海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca258e9017ca6fa12540ed1
原文节选
第二十条（节选）　使用特定海域不足三个月，可能对国防安全、公共利益、海上交通安全和其他用海活动造成重大影响的排他性用海活动，应当按照国家有关规定办理临时用海审批手续。
依指定依据办理
-/
def check_fc170a2f30e4_20 : Rule := ⟨.basis, "使用特定海域不足三个月，可能对国防安全、公共利益、海上交通安全和其他用海活动造成重大影响的排他性用海活动，", "按照国家有关规定", "办理临时用海审批手续"⟩
theorem rule_fc170a2f30e4_20 (e : Evidence) :
    review check_fc170a2f30e4_20 e = .complete ↔ fulfilled check_fc170a2f30e4_20 e :=
  complete_iff check_fc170a2f30e4_20 e
example : tests check_fc170a2f30e4_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广东省港口管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d3a8d439f
原文节选
第三十三条（节选）　县级以上人民政府港口行政管理部门接到报告后，应当及时提出处理意见，
及时办理
-/
def check_5cb5fa1f73a2_33 : Rule := ⟨.time, "县级以上人民政府港口行政管理部门接到报告后，", "及时", "提出处理意见"⟩
theorem rule_5cb5fa1f73a2_33 (e : Evidence) :
    review check_5cb5fa1f73a2_33 e = .complete ↔ fulfilled check_5cb5fa1f73a2_33 e :=
  complete_iff check_5cb5fa1f73a2_33 e
example : tests check_5cb5fa1f73a2_33 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广东省港口管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d3a8d439f
原文节选
第三十七条（节选）　引航结束时，被引船舶方应当按照国家规定支付引航费。
依指定依据办理
-/
def check_5cb5fa1f73a2_37 : Rule := ⟨.basis, "引航结束时，被引船舶方", "按照国家规定", "支付引航费"⟩
theorem rule_5cb5fa1f73a2_37 (e : Evidence) :
    review check_5cb5fa1f73a2_37 e = .complete ↔ fulfilled check_5cb5fa1f73a2_37 e :=
  complete_iff check_5cb5fa1f73a2_37 e
example : tests check_5cb5fa1f73a2_37 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广东省爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167f8acdd9f6682
原文节选
第三十六条（节选）　公共厕所应当免费向公众开放。
免费办理
-/
def check_27e71cb82a11_36 : Rule := ⟨.free, "公共厕所", "免费", "向公众开放"⟩
theorem rule_27e71cb82a11_36 (e : Evidence) :
    review check_27e71cb82a11_36 e = .complete ↔ fulfilled check_27e71cb82a11_36 e :=
  complete_iff check_27e71cb82a11_36 e
example : tests check_27e71cb82a11_36 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广东省爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167f8acdd9f6682
原文节选
第六十一条（节选）　各级爱卫会应当定期对爱国卫生工作进行指导、检查和监督，
周期办理
-/
def check_27e71cb82a11_61 : Rule := ⟨.period, "各级爱卫会", "定期", "对爱国卫生工作进行指导、检查和监督"⟩
theorem rule_27e71cb82a11_61 (e : Evidence) :
    review check_27e71cb82a11_61 e = .complete ↔ fulfilled check_27e71cb82a11_61 e :=
  complete_iff check_27e71cb82a11_61 e
example : tests check_27e71cb82a11_61 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广东省环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a210958ccf05c0
原文节选
第十五条（节选）　使用海域的单位、个人应当及时清除其用海范围内的生活垃圾等废弃物；
及时办理
-/
def check_64dad8361302_15 : Rule := ⟨.time, "使用海域的单位、个人", "及时", "清除其用海范围内的生活垃圾等废弃物"⟩
theorem rule_64dad8361302_15 (e : Evidence) :
    review check_64dad8361302_15 e = .complete ↔ fulfilled check_64dad8361302_15 e :=
  complete_iff check_64dad8361302_15 e
example : tests check_64dad8361302_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广东省电梯使用安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3ad3a22b9
原文节选
第十八条（节选）　电梯维护保养单位发现电梯存在事故隐患的，应当及时告知电梯使用管理人，
及时办理
-/
def check_14da31b3fd67_18 : Rule := ⟨.time, "电梯维护保养单位发现电梯存在事故隐患的，", "及时", "告知电梯使用管理人"⟩
theorem rule_14da31b3fd67_18 (e : Evidence) :
    review check_14da31b3fd67_18 e = .complete ↔ fulfilled check_14da31b3fd67_18 e :=
  complete_iff check_14da31b3fd67_18 e
example : tests check_14da31b3fd67_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广东省社会保险基金监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284c46b30b12
原文节选
第二十五条（节选）　执法检查结束后，执法检查组应当及时提出执法检查报告。
及时办理
-/
def check_1f31acfacfe0_25 : Rule := ⟨.time, "执法检查结束后，执法检查组", "及时", "提出执法检查报告"⟩
theorem rule_1f31acfacfe0_25 (e : Evidence) :
    review check_1f31acfacfe0_25 e = .complete ↔ fulfilled check_1f31acfacfe0_25 e :=
  complete_iff check_1f31acfacfe0_25 e
example : tests check_1f31acfacfe0_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
