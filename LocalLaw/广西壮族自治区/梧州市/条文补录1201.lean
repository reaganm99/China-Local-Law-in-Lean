import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《梧州市中心城区绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187fa700e2d0d7b
原文节选
第七条（节选）　城市绿化行政主管部门应当向社会公布统一受理投诉、举报的电话，
社会公开
-/
def check_2f3a3e84ee96_7 : Rule := ⟨.publicNotice, "城市绿化行政主管部门", "向社会", "公布统一受理投诉、举报的电话"⟩
theorem rule_2f3a3e84ee96_7 (e : Evidence) :
    review check_2f3a3e84ee96_7 e = .complete ↔ fulfilled check_2f3a3e84ee96_7 e :=
  complete_iff check_2f3a3e84ee96_7 e
example : tests check_2f3a3e84ee96_7 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《梧州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018552db11336710
原文节选
第十条（节选）　公安机关、农业农村、城市管理监督等部门应当向社会公布举报投诉电话、信箱等，
社会公开
-/
def check_de6a1a24cc7b_10 : Rule := ⟨.publicNotice, "公安机关、农业农村、城市管理监督等部门", "向社会", "公布举报投诉电话、信箱等"⟩
theorem rule_de6a1a24cc7b_10 (e : Evidence) :
    review check_de6a1a24cc7b_10 e = .complete ↔ fulfilled check_de6a1a24cc7b_10 e :=
  complete_iff check_de6a1a24cc7b_10 e
example : tests check_de6a1a24cc7b_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《梧州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018552db11336710
原文节选
第二十三条（节选）　犬只伤害他人的，养犬人应当立即将被伤害人送至医疗机构诊治，
立即办理
-/
def check_de6a1a24cc7b_23 : Rule := ⟨.time, "犬只伤害他人的，养犬人", "立即", "将被伤害人送至医疗机构诊治"⟩
theorem rule_de6a1a24cc7b_23 (e : Evidence) :
    review check_de6a1a24cc7b_23 e = .complete ↔ fulfilled check_de6a1a24cc7b_23 e :=
  complete_iff check_de6a1a24cc7b_23 e
example : tests check_de6a1a24cc7b_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《梧州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f5cc601964443
原文节选
第十六条（节选）　因工程建设等需要，在公共场所临时堆放物料、搭建临时建（构）筑物或者其他设施的，应当按照有关规定办理审批手续。
依指定依据办理
-/
def check_51a243f639ad_16 : Rule := ⟨.basis, "因工程建设等需要，在公共场所临时堆放物料、搭建临时建（构）筑物或者其他设施的，", "按照有关规定", "办理审批手续"⟩
theorem rule_51a243f639ad_16 (e : Evidence) :
    review check_51a243f639ad_16 e = .complete ↔ fulfilled check_51a243f639ad_16 e :=
  complete_iff check_51a243f639ad_16 e
example : tests check_51a243f639ad_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《梧州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f5cc601964443
原文节选
第二十三条（节选）　井盖和渠盖出现移位、破损、缺失的，在发现或者接到报告通知后，应当及时设置明显警示标志和采取临时防护措施，
及时办理
-/
def check_51a243f639ad_23 : Rule := ⟨.time, "井盖和渠盖出现移位、破损、缺失的，在发现或者接到报告通知后，", "及时", "设置明显警示标志和采取临时防护措施"⟩
theorem rule_51a243f639ad_23 (e : Evidence) :
    review check_51a243f639ad_23 e = .complete ↔ fulfilled check_51a243f639ad_23 e :=
  complete_iff check_51a243f639ad_23 e
example : tests check_51a243f639ad_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《梧州市宝石加工环境污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019efe47a2d95f5c
原文节选
第十九条（节选）　被检查者应当如实反映情况，
如实提供
-/
def check_eced47e0f1b6_19 : Rule := ⟨.truthful, "被检查者", "如实", "反映情况"⟩
theorem rule_eced47e0f1b6_19 (e : Evidence) :
    review check_eced47e0f1b6_19 e = .complete ↔ fulfilled check_eced47e0f1b6_19 e :=
  complete_iff check_eced47e0f1b6_19 e
example : tests check_eced47e0f1b6_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《梧州市推进文明城市建设规定》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019052a878ee0d6e
原文节选
第九条（节选）　市、县（市、区）网信部门应当会同发展改革、公安、文化、金融、电信、市场监管、广播电视等部门加强网络空间生态治理，
会同办理
-/
def check_1e87e22ea954_9 : Rule := ⟨.joint, "市、县（市、区）网信部门", "会同发展改革、公安、文化、金融、电信、市场监管、广播电视等部门", "加强网络空间生态治理"⟩
theorem rule_1e87e22ea954_9 (e : Evidence) :
    review check_1e87e22ea954_9 e = .complete ↔ fulfilled check_1e87e22ea954_9 e :=
  complete_iff check_1e87e22ea954_9 e
example : tests check_1e87e22ea954_9 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《梧州市推进文明城市建设规定》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019052a878ee0d6e
原文节选
第十五条（节选）　市、县（市、区）人民政府市场监管部门应当会同农业农村、卫生健康、自然资源、城市管理、商务、林业等部门加强农贸市场的监督管理，
会同办理
-/
def check_1e87e22ea954_15 : Rule := ⟨.joint, "市、县（市、区）人民政府市场监管部门", "会同农业农村、卫生健康、自然资源、城市管理、商务、林业等部门", "加强农贸市场的监督管理"⟩
theorem rule_1e87e22ea954_15 (e : Evidence) :
    review check_1e87e22ea954_15 e = .complete ↔ fulfilled check_1e87e22ea954_15 e :=
  complete_iff check_1e87e22ea954_15 e
example : tests check_1e87e22ea954_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《梧州市文化旅游发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e2525019b68395dfc2a0e
原文节选
第九条（节选）　市、县（市、区）人民政府文化和旅游主管部门应当会同发展改革、自然资源、住房和城乡建设、生态环境、交通运输、农业农村等部门编制文化旅游发展规划，
会同办理
-/
def check_45404e6a94eb_9 : Rule := ⟨.joint, "市、县（市、区）人民政府文化和旅游主管部门", "会同发展改革、自然资源、住房和城乡建设、生态环境、交通运输、农业农村等部门", "编制文化旅游发展规划"⟩
theorem rule_45404e6a94eb_9 (e : Evidence) :
    review check_45404e6a94eb_9 e = .complete ↔ fulfilled check_45404e6a94eb_9 e :=
  complete_iff check_45404e6a94eb_9 e
example : tests check_45404e6a94eb_9 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《梧州市文化旅游发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e2525019b68395dfc2a0e
原文节选
第二十九条（节选）　市、县（市、区）人民政府文化和旅游主管部门应当会同人力资源和社会保障、教育等部门建立完善文化旅游从业人员职业技能培训机制。
会同办理
-/
def check_45404e6a94eb_29 : Rule := ⟨.joint, "市、县（市、区）人民政府文化和旅游主管部门", "会同人力资源和社会保障、教育等部门", "建立完善文化旅游从业人员职业技能培训机制"⟩
theorem rule_45404e6a94eb_29 (e : Evidence) :
    review check_45404e6a94eb_29 e = .complete ↔ fulfilled check_45404e6a94eb_29 e :=
  complete_iff check_45404e6a94eb_29 e
example : tests check_45404e6a94eb_29 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《梧州市烟花爆竹燃放管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb6df2fd24d18
原文节选
第十四条（节选）　公安机关、应急管理部门接到举报后应当及时调查处理，
及时办理
-/
def check_01eec95bb12e_14 : Rule := ⟨.time, "公安机关、应急管理部门接到举报后", "及时", "调查处理"⟩
theorem rule_01eec95bb12e_14 (e : Evidence) :
    review check_01eec95bb12e_14 e = .complete ↔ fulfilled check_01eec95bb12e_14 e :=
  complete_iff check_01eec95bb12e_14 e
example : tests check_01eec95bb12e_14 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《梧州市电动车停放充电消防安全规定》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f5cd4a06b4147
原文节选
第十条（节选）　物业服务人在其服务区域内对违反本规定第七条规定的行为应当及时依法劝阻、制止或者采取有效措施处理；
及时办理
-/
def check_7bceff74030e_10 : Rule := ⟨.time, "物业服务人在其服务区域内对违反本规定第七条规定的行为", "及时", "依法劝阻、制止或者采取有效措施处理"⟩
theorem rule_7bceff74030e_10 (e : Evidence) :
    review check_7bceff74030e_10 e = .complete ↔ fulfilled check_7bceff74030e_10 e :=
  complete_iff check_7bceff74030e_10 e
example : tests check_7bceff74030e_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《梧州市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019efe42632f5f35
原文节选
第五条（节选）　已经制定的地方性法规，所依据的上位法已经修改或者废止、所规范的社会实际情况发生重大变化的，应当及时予以修改或者废止。
及时办理
-/
def check_611093d40eb6_5 : Rule := ⟨.time, "已经制定的地方性法规，所依据的上位法已经修改或者废止、所规范的社会实际情况发生重大变化的，", "及时", "予以修改或者废止"⟩
theorem rule_611093d40eb6_5 (e : Evidence) :
    review check_611093d40eb6_5 e = .complete ↔ fulfilled check_611093d40eb6_5 e :=
  complete_iff check_611093d40eb6_5 e
example : tests check_611093d40eb6_5 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
