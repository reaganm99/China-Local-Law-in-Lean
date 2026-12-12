import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《苏州园林保护和管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c98f7d0a6e
原文节选
第二十七条（节选）　当事人对行政处罚决定不服的，可以依法申请行政复议或者提起行政诉讼。
条件许可行为
-/
def check_86ca08137400_27 : Rule := ⟨.may, some "当事人对行政处罚决定不服的", none, "依法申请行政复议或者提起行政诉讼"⟩
theorem rule_86ca08137400_27 (x : Request) :
    basis check_86ca08137400_27 x = .allowed ↔ established check_86ca08137400_27 x :=
  basis_iff check_86ca08137400_27 x
example : tests check_86ca08137400_27 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《苏州市专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4c1ca0597
原文节选
第六条（节选）　获得省级以上科技成果奖的，可以按照市人事行政主管部门的有关规定折算继续教育学时。
条件许可行为
-/
def check_2a212e78adea_6 : Rule := ⟨.may, some "获得省级以上科技成果奖的", none, "按照市人事行政主管部门的有关规定折算继续教育学时"⟩
theorem rule_2a212e78adea_6 (x : Request) :
    basis check_2a212e78adea_6 x = .allowed ↔ established check_2a212e78adea_6 x :=
  basis_iff check_2a212e78adea_6 x
example : tests check_2a212e78adea_6 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《苏州市中小学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca9e950b17
原文节选
第二十八条（节选）　对受伤害学生的伤残程度有争议的，可以依据国家有关规定委托具有相应鉴定资格的机构进行鉴定。
条件许可行为
-/
def check_a34320c337fa_28 : Rule := ⟨.may, some "对受伤害学生的伤残程度有争议的", none, "依据国家有关规定委托具有相应鉴定资格的机构进行鉴定"⟩
theorem rule_a34320c337fa_28 (x : Request) :
    basis check_a34320c337fa_28 x = .allowed ↔ established check_a34320c337fa_28 x :=
  basis_iff check_a34320c337fa_28 x
example : tests check_a34320c337fa_28 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《苏州市中小学生心理健康促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c9418fd1b3853
原文节选
第二十五条（节选）　学生发现自己或者同学有情绪长期低落或者言语、行为明显异常等情况的，可以向教师、父母或者其他监护人反映并寻求支持和帮助。
条件许可行为
-/
def check_fc0418839e1d_25 : Rule := ⟨.may, some "学生发现自己或者同学有情绪长期低落或者言语、行为明显异常等情况的", none, "向教师、父母或者其他监护人反映并寻求支持和帮助"⟩
theorem rule_fc0418839e1d_25 (x : Request) :
    basis check_fc0418839e1d_25 x = .allowed ↔ established check_fc0418839e1d_25 x :=
  basis_iff check_fc0418839e1d_25 x
example : tests check_fc0418839e1d_25 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《苏州市乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc53651ce6eb0
原文节选
第三十五条（节选）　村民住房位于搬迁撤并类村庄或者其他一般类村庄且不具备翻建条件、自愿退出原有宅基地的，镇人民政府可以在符合村庄规划前提下引导村民在规划发展类村庄建房。
条件许可行为
-/
def check_c2dd2bc45fb5_35 : Rule := ⟨.may, some "村民住房位于搬迁撤并类村庄或者其他一般类村庄且不具备翻建条件、自愿退出原有宅基地的", some "镇人民政府", "在符合村庄规划前提下引导村民在规划发展类村庄建房"⟩
theorem rule_c2dd2bc45fb5_35 (x : Request) :
    basis check_c2dd2bc45fb5_35 x = .allowed ↔ established check_c2dd2bc45fb5_35 x :=
  basis_iff check_c2dd2bc45fb5_35 x
example : tests check_c2dd2bc45fb5_35 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《苏州市人民代表大会代表议案工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db8646f5e77f4
原文节选
第十条（节选）　对不符合议案基本要求的，可以建议代表修改完善后重新提出或者改作建议、批评和意见提出。
条件许可行为
-/
def check_7041f0cb600a_10 : Rule := ⟨.may, some "对不符合议案基本要求的", none, "建议代表修改完善后重新提出或者改作建议、批评和意见提出"⟩
theorem rule_7041f0cb600a_10 (x : Request) :
    basis check_7041f0cb600a_10 x = .allowed ↔ established check_7041f0cb600a_10 x :=
  basis_iff check_7041f0cb600a_10 x
example : tests check_7041f0cb600a_10 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《苏州市人民代表大会代表议案工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db8646f5e77f4
原文节选
第十二条（节选）　对不符合议案基本要求的，可以建议代表修改完善后重新提出。
条件许可行为
-/
def check_7041f0cb600a_12 : Rule := ⟨.may, some "对不符合议案基本要求的", none, "建议代表修改完善后重新提出"⟩
theorem rule_7041f0cb600a_12 (x : Request) :
    basis check_7041f0cb600a_12 x = .allowed ↔ established check_7041f0cb600a_12 x :=
  basis_iff check_7041f0cb600a_12 x
example : tests check_7041f0cb600a_12 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《苏州市人民代表大会常务委员会关于执法检查的规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612837fe9e7778
原文节选
第十二条（节选）　常务委员会组成人员可以就执法检查中发现的重大问题依法提出质询。
主体许可行为
-/
def check_b3983d5759e7_12 : Rule := ⟨.may, none, some "常务委员会组成人员", "就执法检查中发现的重大问题依法提出质询"⟩
theorem rule_b3983d5759e7_12 (x : Request) :
    basis check_b3983d5759e7_12 x = .allowed ↔ established check_b3983d5759e7_12 x :=
  basis_iff check_b3983d5759e7_12 x
example : tests check_b3983d5759e7_12 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《苏州市低空经济促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f39fb7e5694f
原文节选
第二十三条（节选）　公安机关和应急管理部门可以根据实际需要设立用于警务活动和应急救援的临时起降场所。
主体许可行为
-/
def check_5960372a926a_23 : Rule := ⟨.may, none, some "公安机关和应急管理部门", "根据实际需要设立用于警务活动和应急救援的临时起降场所"⟩
theorem rule_5960372a926a_23 (x : Request) :
    basis check_5960372a926a_23 x = .allowed ↔ established check_5960372a926a_23 x :=
  basis_iff check_5960372a926a_23 x
example : tests check_5960372a926a_23 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《苏州市低空经济促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f39fb7e5694f
原文节选
第五十条（节选）　先予支付后，低空安全保障基金管理机构可以依法追偿。
条件许可行为
-/
def check_5960372a926a_50 : Rule := ⟨.may, some "先予支付后", some "低空安全保障基金管理机构", "依法追偿"⟩
theorem rule_5960372a926a_50 (x : Request) :
    basis check_5960372a926a_50 x = .allowed ↔ established check_5960372a926a_50 x :=
  basis_iff check_5960372a926a_50 x
example : tests check_5960372a926a_50 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《苏州市低空经济促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f39fb7e5694f
原文节选
第五十四条（节选）　使用无人驾驶航空器违反飞行管理规定、扰乱公共秩序或者危及公共安全的，公安机关可以会同有关部门依法采取必要技术防控、扣押有关物品、责令停止飞行、查封违法活动场所等紧急处置措施。
条件许可行为
-/
def check_5960372a926a_54 : Rule := ⟨.may, some "使用无人驾驶航空器违反飞行管理规定、扰乱公共秩序或者危及公共安全的", some "公安机关", "会同有关部门依法采取必要技术防控、扣押有关物品、责令停止飞行、查封违法活动场所等紧急处置措施"⟩
theorem rule_5960372a926a_54 (x : Request) :
    basis check_5960372a926a_54 x = .allowed ↔ established check_5960372a926a_54 x :=
  basis_iff check_5960372a926a_54 x
example : tests check_5960372a926a_54 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《苏州市住宅区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a87150e287d
原文节选
第十七条（节选）　业主对业主大会表决结果存在异议的，可以向镇人民政府（街道办事处）反映。
条件许可行为
-/
def check_fe2ad679a073_17 : Rule := ⟨.may, some "业主对业主大会表决结果存在异议的", none, "向镇人民政府（街道办事处）反映"⟩
theorem rule_fe2ad679a073_17 (x : Request) :
    basis check_fe2ad679a073_17 x = .allowed ↔ established check_fe2ad679a073_17 x :=
  basis_iff check_fe2ad679a073_17 x
example : tests check_fe2ad679a073_17 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《苏州市住宅区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a87150e287d
原文节选
第二十四条（节选）　业主委员会可以委托物业服务人协助公告信息。
主体许可行为
-/
def check_fe2ad679a073_24 : Rule := ⟨.may, none, some "业主委员会", "委托物业服务人协助公告信息"⟩
theorem rule_fe2ad679a073_24 (x : Request) :
    basis check_fe2ad679a073_24 x = .allowed ↔ established check_fe2ad679a073_24 x :=
  basis_iff check_fe2ad679a073_24 x
example : tests check_fe2ad679a073_24 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《苏州市住宅区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a87150e287d
原文节选
第四十四条（节选）　物业服务企业可以按照有关规定享受相应优惠扶持政策。
主体许可行为
-/
def check_fe2ad679a073_44 : Rule := ⟨.may, none, some "物业服务企业", "按照有关规定享受相应优惠扶持政策"⟩
theorem rule_fe2ad679a073_44 (x : Request) :
    basis check_fe2ad679a073_44 x = .allowed ↔ established check_fe2ad679a073_44 x :=
  basis_iff check_fe2ad679a073_44 x
example : tests check_fe2ad679a073_44 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《苏州市住宅区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a87150e287d
原文节选
第七十九条（节选）　业主大会或者业主委员会作出的决定侵害业主合法权益的，受侵害的业主可以请求人民法院予以撤销。
条件许可行为
-/
def check_fe2ad679a073_79 : Rule := ⟨.may, some "业主大会或者业主委员会作出的决定侵害业主合法权益的", some "受侵害的业主", "请求人民法院予以撤销"⟩
theorem rule_fe2ad679a073_79 (x : Request) :
    basis check_fe2ad679a073_79 x = .allowed ↔ established check_fe2ad679a073_79 x :=
  basis_iff check_fe2ad679a073_79 x
example : tests check_fe2ad679a073_79 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《苏州市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6f020bb10f6b
原文节选
第十八条（节选）　标准地名不足以明确指示该站地理位置信息的，可以使用旅游景区、标志性建筑物或者与公众生活密切相关的其他名称命名。
条件许可行为
-/
def check_b348a4d7de94_18 : Rule := ⟨.may, some "标准地名不足以明确指示该站地理位置信息的", none, "使用旅游景区、标志性建筑物或者与公众生活密切相关的其他名称命名"⟩
theorem rule_b348a4d7de94_18 (x : Request) :
    basis check_b348a4d7de94_18 x = .allowed ↔ established check_b348a4d7de94_18 x :=
  basis_iff check_b348a4d7de94_18 x
example : tests check_b348a4d7de94_18 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《苏州市公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a69fd79e4
原文节选
第三十七条（节选）　拒不接受调查、处理的，公路管理机构可以扣留车辆。
条件许可行为
-/
def check_730129860432_37 : Rule := ⟨.may, some "拒不接受调查、处理的", some "公路管理机构", "扣留车辆"⟩
theorem rule_730129860432_37 (x : Request) :
    basis check_730129860432_37 x = .allowed ↔ established check_730129860432_37 x :=
  basis_iff check_730129860432_37 x
example : tests check_730129860432_37 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《苏州市内河交通安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba617a3f5b0161c5d8c06805e2
原文节选
第十二条（节选）　市地方海事管理机构可以根据保障通航安全的实际需要发布通航规定。
主体许可行为
-/
def check_633b3e8c3d07_12 : Rule := ⟨.may, none, some "市地方海事管理机构", "根据保障通航安全的实际需要发布通航规定"⟩
theorem rule_633b3e8c3d07_12 (x : Request) :
    basis check_633b3e8c3d07_12 x = .allowed ↔ established check_633b3e8c3d07_12 x :=
  basis_iff check_633b3e8c3d07_12 x
example : tests check_633b3e8c3d07_12 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《苏州市内河交通安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba617a3f5b0161c5d8c06805e2
原文节选
第三十八条（节选）　船舶、浮动设施未按照要求驶向指定地点或者擅自离开指定地点的，地方海事管理机构可以依法采取强制措施。
条件许可行为
-/
def check_633b3e8c3d07_38 : Rule := ⟨.may, some "船舶、浮动设施未按照要求驶向指定地点或者擅自离开指定地点的", some "地方海事管理机构", "依法采取强制措施"⟩
theorem rule_633b3e8c3d07_38 (x : Request) :
    basis check_633b3e8c3d07_38 x = .allowed ↔ established check_633b3e8c3d07_38 x :=
  basis_iff check_633b3e8c3d07_38 x
example : tests check_633b3e8c3d07_38 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《苏州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f61c176012cb5
原文节选
第二十八条（节选）　各代表团审议地方性法规案时，可以要求有关机关、组织派人介绍情况。
条件许可行为
-/
def check_7b2fa61a8f39_28 : Rule := ⟨.may, some "各代表团审议地方性法规案时", none, "要求有关机关、组织派人介绍情况"⟩
theorem rule_7b2fa61a8f39_28 (x : Request) :
    basis check_7b2fa61a8f39_28 x = .allowed ↔ established check_7b2fa61a8f39_28 x :=
  basis_iff check_7b2fa61a8f39_28 x
example : tests check_7b2fa61a8f39_28 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《苏州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f61c176012cb5
原文节选
第三十四条（节选）　主任会议认为地方性法规案有重大问题需要进一步研究的，可以建议提案人修改完善后再向常务委员会提出。
条件许可行为
-/
def check_7b2fa61a8f39_34 : Rule := ⟨.may, some "主任会议认为地方性法规案有重大问题需要进一步研究的", none, "建议提案人修改完善后再向常务委员会提出"⟩
theorem rule_7b2fa61a8f39_34 (x : Request) :
    basis check_7b2fa61a8f39_34 x = .allowed ↔ established check_7b2fa61a8f39_34 x :=
  basis_iff check_7b2fa61a8f39_34 x
example : tests check_7b2fa61a8f39_34 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《苏州市古村落保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d08fed104b
原文节选
第二十条（节选）　古村落的居民可以以其所有的古建筑、房屋、资金等入股参与古村落保护和利用。
主体许可行为
-/
def check_4b4dd3722bfd_20 : Rule := ⟨.may, none, some "古村落的居民", "以其所有的古建筑、房屋、资金等入股参与古村落保护和利用"⟩
theorem rule_4b4dd3722bfd_20 (x : Request) :
    basis check_4b4dd3722bfd_20 x = .allowed ↔ established check_4b4dd3722bfd_20 x :=
  basis_iff check_4b4dd3722bfd_20 x
example : tests check_4b4dd3722bfd_20 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《苏州市古村落保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d08fed104b
原文节选
第二十三条（节选）　政府可以通过货币补偿或者产权置换的方式收购古村落内的古建筑、房屋的产权。
主体许可行为
-/
def check_4b4dd3722bfd_23 : Rule := ⟨.may, none, some "政府", "通过货币补偿或者产权置换的方式收购古村落内的古建筑、房屋的产权"⟩
theorem rule_4b4dd3722bfd_23 (x : Request) :
    basis check_4b4dd3722bfd_23 x = .allowed ↔ established check_4b4dd3722bfd_23 x :=
  basis_iff check_4b4dd3722bfd_23 x
example : tests check_4b4dd3722bfd_23 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《苏州市地名管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283c3c5a7bac
原文节选
第十八条（节选）　当两个交叉口间隔大于三百米时，可以适当增加地名标志的设置数量。
条件许可行为
-/
def check_6990b51241d3_18 : Rule := ⟨.may, some "当两个交叉口间隔大于三百米时", none, "适当增加地名标志的设置数量"⟩
theorem rule_6990b51241d3_18 (x : Request) :
    basis check_6990b51241d3_18 x = .allowed ↔ established check_6990b51241d3_18 x :=
  basis_iff check_6990b51241d3_18 x
example : tests check_6990b51241d3_18 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《苏州市太湖生态岛条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a37c1e73c05e6
原文节选
第二十六条（节选）　市、吴中区人民政府可以就太湖生态岛生态补偿的范围、标准、方式等作出特别规定。
主体许可行为
-/
def check_a43f45a88a07_26 : Rule := ⟨.may, none, some "市、吴中区人民政府", "就太湖生态岛生态补偿的范围、标准、方式等作出特别规定"⟩
theorem rule_a43f45a88a07_26 (x : Request) :
    basis check_a43f45a88a07_26 x = .allowed ↔ established check_a43f45a88a07_26 x :=
  basis_iff check_a43f45a88a07_26 x
example : tests check_a43f45a88a07_26 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《苏州市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08f0e0174a0ca8d500150
原文节选
第十九条（节选）　职工将三周岁以下婴幼儿寄托于婴幼儿照护服务机构的，可以按照有关规定向用人单位申请报销保育教育费。
条件许可行为
-/
def check_d1d6580b7926_19 : Rule := ⟨.may, some "职工将三周岁以下婴幼儿寄托于婴幼儿照护服务机构的", none, "按照有关规定向用人单位申请报销保育教育费"⟩
theorem rule_d1d6580b7926_19 (x : Request) :
    basis check_d1d6580b7926_19 x = .allowed ↔ established check_d1d6580b7926_19 x :=
  basis_iff check_d1d6580b7926_19 x
example : tests check_d1d6580b7926_19 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《苏州市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290195414601162524
原文节选
第十一条（节选）　小型、微型企业等规模较小的生产经营单位可以针对本单位生产经营特点制定包括前两款规定内容的综合性安全生产规章制度。
主体许可行为
-/
def check_a9176b608e05_11 : Rule := ⟨.may, none, some "小型、微型企业等规模较小的生产经营单位", "针对本单位生产经营特点制定包括前两款规定内容的综合性安全生产规章制度"⟩
theorem rule_a9176b608e05_11 (x : Request) :
    basis check_a9176b608e05_11 x = .allowed ↔ established check_a9176b608e05_11 x :=
  basis_iff check_a9176b608e05_11 x
example : tests check_a9176b608e05_11 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《苏州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c8cb4b09a3
原文节选
第十条（节选）　居民委员会、村民委员会可以承接政府购买的居家养老服务项目。
主体许可行为
-/
def check_1eea07e43284_10 : Rule := ⟨.may, none, some "居民委员会、村民委员会", "承接政府购买的居家养老服务项目"⟩
theorem rule_1eea07e43284_10 (x : Request) :
    basis check_1eea07e43284_10 x = .allowed ↔ established check_1eea07e43284_10 x :=
  basis_iff check_1eea07e43284_10 x
example : tests check_1eea07e43284_10 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《苏州市慈善促进条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6917019072afef173c3f
原文节选
第六条（节选）　慈善组织可以采取基金会、社会团体、社会服务机构等组织形式。
主体许可行为
-/
def check_e5161a844eab_6 : Rule := ⟨.may, none, some "慈善组织", "采取基金会、社会团体、社会服务机构等组织形式"⟩
theorem rule_e5161a844eab_6 (x : Request) :
    basis check_e5161a844eab_6 x = .allowed ↔ established check_e5161a844eab_6 x :=
  basis_iff check_e5161a844eab_6 x
example : tests check_e5161a844eab_6 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《苏州市慈善促进条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6917019072afef173c3f
原文节选
第十一条（节选）　自然人、法人和非法人组织可以通过捐赠财产或者提供服务等方式开展慈善活动。
主体许可行为
-/
def check_e5161a844eab_11 : Rule := ⟨.may, none, some "自然人、法人和非法人组织", "通过捐赠财产或者提供服务等方式开展慈善活动"⟩
theorem rule_e5161a844eab_11 (x : Request) :
    basis check_e5161a844eab_11 x = .allowed ↔ established check_e5161a844eab_11 x :=
  basis_iff check_e5161a844eab_11 x
example : tests check_e5161a844eab_11 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《苏州市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601658a512b0b0e90
原文节选
第三十六条（节选）　对危险房屋采取大修、翻建等解危措施的，可以依法提取住房公积金。
条件许可行为
-/
def check_5d58f81c4c83_36 : Rule := ⟨.may, some "对危险房屋采取大修、翻建等解危措施的", none, "依法提取住房公积金"⟩
theorem rule_5d58f81c4c83_36 (x : Request) :
    basis check_5d58f81c4c83_36 x = .allowed ↔ established check_5d58f81c4c83_36 x :=
  basis_iff check_5d58f81c4c83_36 x
example : tests check_5d58f81c4c83_36 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《苏州市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601658a512b0b0e90
原文节选
第三十七条（节选）　房屋使用安全责任人无力承担或者无法全部承担解危费用的，可以向房屋所在地的县级市（区）住房城乡建设部门提出解危救助申请。
条件许可行为
-/
def check_5d58f81c4c83_37 : Rule := ⟨.may, some "房屋使用安全责任人无力承担或者无法全部承担解危费用的", none, "向房屋所在地的县级市（区）住房城乡建设部门提出解危救助申请"⟩
theorem rule_5d58f81c4c83_37 (x : Request) :
    basis check_5d58f81c4c83_37 x = .allowed ↔ established check_5d58f81c4c83_37 x :=
  basis_iff check_5d58f81c4c83_37 x
example : tests check_5d58f81c4c83_37 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《苏州市排水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c657b30728
原文节选
第二十二条（节选）　业主委员会、业主发现窨井盖缺损或者雨水、污水外溢的，有权向物业服务企业、维护运营单位报告。
条件权利行使
-/
def check_6104692c48a8_22 : Rule := ⟨.right, some "业主委员会、业主发现窨井盖缺损或者雨水、污水外溢的", none, "向物业服务企业、维护运营单位报告"⟩
theorem rule_6104692c48a8_22 (x : Request) :
    basis check_6104692c48a8_22 x = .entitled ↔ established check_6104692c48a8_22 x :=
  basis_iff check_6104692c48a8_22 x
example : tests check_6104692c48a8_22 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《苏州市数据条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018584f63d76114b
原文节选
第三十九条（节选）　市场主体交易过程中发生纠纷的，可以提请数据交易场所进行协调处理。
条件许可行为
-/
def check_d4fabcc0b2f3_39 : Rule := ⟨.may, some "市场主体交易过程中发生纠纷的", none, "提请数据交易场所进行协调处理"⟩
theorem rule_d4fabcc0b2f3_39 (x : Request) :
    basis check_d4fabcc0b2f3_39 x = .allowed ↔ established check_d4fabcc0b2f3_39 x :=
  basis_iff check_d4fabcc0b2f3_39 x
example : tests check_d4fabcc0b2f3_39 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《苏州市数据条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018584f63d76114b
原文节选
第六十条（节选）　个人数据处理者未删除的，个人有权请求删除。
条件权利行使
-/
def check_d4fabcc0b2f3_60 : Rule := ⟨.right, some "个人数据处理者未删除的", some "个人", "请求删除"⟩
theorem rule_d4fabcc0b2f3_60 (x : Request) :
    basis check_d4fabcc0b2f3_60 x = .entitled ↔ established check_d4fabcc0b2f3_60 x :=
  basis_iff check_d4fabcc0b2f3_60 x
example : tests check_d4fabcc0b2f3_60 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《苏州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017f000934b01590
原文节选
第八条（节选）　任何单位和个人有权对文明行为促进工作提出意见和建议；
主体权利行使
-/
def check_92cac1c3cecb_8 : Rule := ⟨.right, none, some "任何单位和个人", "对文明行为促进工作提出意见和建议"⟩
theorem rule_92cac1c3cecb_8 (x : Request) :
    basis check_92cac1c3cecb_8 x = .entitled ↔ established check_92cac1c3cecb_8 x :=
  basis_iff check_92cac1c3cecb_8 x
example : tests check_92cac1c3cecb_8 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《苏州市档案条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba617a3f5b0161c65f3dae05ff
原文节选
第三十四条（节选）　单位和个人对各级各类档案馆拒绝提供利用档案有异议的，有权向档案行政管理部门、有关主管部门申诉。
条件权利行使
-/
def check_3bcc3d766935_34 : Rule := ⟨.right, some "单位和个人对各级各类档案馆拒绝提供利用档案有异议的", none, "向档案行政管理部门、有关主管部门申诉"⟩
theorem rule_3bcc3d766935_34 (x : Request) :
    basis check_3bcc3d766935_34 x = .entitled ↔ established check_3bcc3d766935_34 x :=
  basis_iff check_3bcc3d766935_34 x
example : tests check_3bcc3d766935_34 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《苏州市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084004c7f1f7d
原文节选
第八条（节选）　任何单位和个人有权对违反河道管理法律、法规的行为进行劝阻和举报。
主体权利行使
-/
def check_11feb2690c8f_8 : Rule := ⟨.right, none, some "任何单位和个人", "对违反河道管理法律、法规的行为进行劝阻和举报"⟩
theorem rule_11feb2690c8f_8 (x : Request) :
    basis check_11feb2690c8f_8 x = .entitled ↔ established check_11feb2690c8f_8 x :=
  basis_iff check_11feb2690c8f_8 x
example : tests check_11feb2690c8f_8 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《苏州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f186651205b6
原文节选
第二十条（节选）　尚未实行生活垃圾定时定点分类投放的，投放管理责任人可以自行决定实行生活垃圾定时定点分类投放。
条件许可行为
-/
def check_bf401be61809_20 : Rule := ⟨.may, some "尚未实行生活垃圾定时定点分类投放的", some "投放管理责任人", "自行决定实行生活垃圾定时定点分类投放"⟩
theorem rule_bf401be61809_20 (x : Request) :
    basis check_bf401be61809_20 x = .allowed ↔ established check_bf401be61809_20 x :=
  basis_iff check_bf401be61809_20 x
example : tests check_bf401be61809_20 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《苏州市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc618642139e0
原文节选
第十九条（节选）　出租、出借或者以其他方式转移含有电梯的场所使用权的，可以约定使用人为使用单位；
条件许可行为
-/
def check_e4260a4354b5_19 : Rule := ⟨.may, some "出租、出借或者以其他方式转移含有电梯的场所使用权的", none, "约定使用人为使用单位"⟩
theorem rule_e4260a4354b5_19 (x : Request) :
    basis check_e4260a4354b5_19 x = .allowed ↔ established check_e4260a4354b5_19 x :=
  basis_iff check_e4260a4354b5_19 x
example : tests check_e4260a4354b5_19 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《苏州市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc618642139e0
原文节选
第二十三条（节选）　未办理电梯使用登记证书注销手续的，登记机关可以采用公告的方式停用电梯或者注销电梯使用登记证书。
条件许可行为
-/
def check_e4260a4354b5_23 : Rule := ⟨.may, some "未办理电梯使用登记证书注销手续的", some "登记机关", "采用公告的方式停用电梯或者注销电梯使用登记证书"⟩
theorem rule_e4260a4354b5_23 (x : Request) :
    basis check_e4260a4354b5_23 x = .allowed ↔ established check_e4260a4354b5_23 x :=
  basis_iff check_e4260a4354b5_23 x
example : tests check_e4260a4354b5_23 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《苏州市禁止开山采石条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da018435dd08fd1786
原文节选
第五条（节选）　任何单位和个人有权对破坏山体的行为进行举报。
主体权利行使
-/
def check_c9844a72defe_5 : Rule := ⟨.right, none, some "任何单位和个人", "对破坏山体的行为进行举报"⟩
theorem rule_c9844a72defe_5 (x : Request) :
    basis check_c9844a72defe_5 x = .entitled ↔ established check_c9844a72defe_5 x :=
  basis_iff check_c9844a72defe_5 x
example : tests check_c9844a72defe_5 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《苏州市精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703cc78828558f
原文节选
第十八条（节选）　市、县级市（区）人民政府及其有关部门可以通过购买服务的方式开展心理咨询、精神障碍的预防、治疗和康复工作。
主体许可行为
-/
def check_d5bf01dbb330_18 : Rule := ⟨.may, none, some "市、县级市（区）人民政府及其有关部门", "通过购买服务的方式开展心理咨询、精神障碍的预防、治疗和康复工作"⟩
theorem rule_d5bf01dbb330_18 (x : Request) :
    basis check_d5bf01dbb330_18 x = .allowed ↔ established check_d5bf01dbb330_18 x :=
  basis_iff check_d5bf01dbb330_18 x
example : tests check_d5bf01dbb330_18 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
