import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《广西壮族自治区各级人民代表大会常务委员会听取和审议专项工作报告条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282238f56420
原文节选
第十条（节选）　作调整的，办事机构应当及时通知常委会组成人员、人大代表和有关机关。
及时办理
-/
def check_4bcaa70420bf_10 : Rule := ⟨.time, "作调整的，办事机构", "及时", "通知常委会组成人员、人大代表和有关机关"⟩
theorem rule_4bcaa70420bf_10 (e : Evidence) :
    review check_4bcaa70420bf_10 e = .complete ↔ fulfilled check_4bcaa70420bf_10 e :=
  complete_iff check_4bcaa70420bf_10 e
example : tests check_4bcaa70420bf_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广西壮族自治区多元化解矛盾纠纷条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943ea5c1105be9
原文节选
第三十条（节选）　和解或者调解不成的，应当及时依法处理，
及时办理
-/
def check_e482dc81a3c5_30 : Rule := ⟨.time, "和解或者调解不成的，", "及时", "依法处理"⟩
theorem rule_e482dc81a3c5_30 (e : Evidence) :
    review check_e482dc81a3c5_30 e = .complete ↔ fulfilled check_e482dc81a3c5_30 e :=
  complete_iff check_e482dc81a3c5_30 e
example : tests check_e482dc81a3c5_30 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广西壮族自治区大数据发展条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018552f9185029ab
原文节选
第十一条（节选）　自治区人民政府大数据主管部门应当会同有关部门建立数据监督管理投诉举报制度，
会同办理
-/
def check_78b8edc354ce_11 : Rule := ⟨.joint, "自治区人民政府大数据主管部门", "会同有关部门", "建立数据监督管理投诉举报制度"⟩
theorem rule_78b8edc354ce_11 (e : Evidence) :
    review check_78b8edc354ce_11 e = .complete ↔ fulfilled check_78b8edc354ce_11 e :=
  complete_iff check_78b8edc354ce_11 e
example : tests check_78b8edc354ce_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广西壮族自治区大数据发展条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018552f9185029ab
原文节选
第七十一条（节选）　发生数据安全事件时，数据安全责任主体应当及时处置并按程序报告，
及时办理
-/
def check_78b8edc354ce_71 : Rule := ⟨.time, "发生数据安全事件时，数据安全责任主体", "及时", "处置并按程序报告"⟩
theorem rule_78b8edc354ce_71 (e : Evidence) :
    review check_78b8edc354ce_71 e = .complete ↔ fulfilled check_78b8edc354ce_71 e :=
  complete_iff check_78b8edc354ce_71 e
example : tests check_78b8edc354ce_71 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee93eb2e60
原文节选
第十条（节选）　对需要维修、改造的，应当及时予以维修、改造。
及时办理
-/
def check_ef1d1c65a24d_10 : Rule := ⟨.time, "对需要维修、改造的，", "及时", "予以维修、改造"⟩
theorem rule_ef1d1c65a24d_10 (e : Evidence) :
    review check_ef1d1c65a24d_10 e = .complete ↔ fulfilled check_ef1d1c65a24d_10 e :=
  complete_iff check_ef1d1c65a24d_10 e
example : tests check_ef1d1c65a24d_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广西壮族自治区文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb612cc913605
原文节选
第十九条（节选）　在工程建设和生产活动中发现文物的，建设、生产单位和个人应当立即局部或者全部停工，
立即办理
-/
def check_9a7551d8aa07_19 : Rule := ⟨.time, "在工程建设和生产活动中发现文物的，建设、生产单位和个人", "立即", "局部或者全部停工"⟩
theorem rule_9a7551d8aa07_19 (e : Evidence) :
    review check_9a7551d8aa07_19 e = .complete ↔ fulfilled check_9a7551d8aa07_19 e :=
  complete_iff check_9a7551d8aa07_19 e
example : tests check_9a7551d8aa07_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广西壮族自治区档案管理条例》
https://flk.npc.gov.cn/detail?id=ff808181986536cb019872f0399b1bc5
原文节选
第十八条（节选）　依法需要经过国家档案主管部门批准的，应当按照有关规定办理审批手续。
依指定依据办理
-/
def check_067042761f6a_18 : Rule := ⟨.basis, "依法需要经过国家档案主管部门批准的，", "按照有关规定", "办理审批手续"⟩
theorem rule_067042761f6a_18 (e : Evidence) :
    review check_067042761f6a_18 e = .complete ↔ fulfilled check_067042761f6a_18 e :=
  complete_iff check_067042761f6a_18 e
example : tests check_067042761f6a_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广西壮族自治区海洋环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb13c187e5ea6
原文节选
第二十二条（节选）　发现造成或者可能造成海洋生态系统危害的，应当及时采取有效措施消除危害，
及时办理
-/
def check_14f0bb271a82_22 : Rule := ⟨.time, "发现造成或者可能造成海洋生态系统危害的，", "及时", "采取有效措施消除危害"⟩
theorem rule_14f0bb271a82_22 (e : Evidence) :
    review check_14f0bb271a82_22 e = .complete ↔ fulfilled check_14f0bb271a82_22 e :=
  complete_iff check_14f0bb271a82_22 e
example : tests check_14f0bb271a82_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广西壮族自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b074929b23895
原文节选
第七十七条（节选）　劝阻无效的，物业服务人应当及时报告相关主管部门。
及时办理
-/
def check_d2c63f5fc350_77 : Rule := ⟨.time, "劝阻无效的，物业服务人", "及时", "报告相关主管部门"⟩
theorem rule_d2c63f5fc350_77 (e : Evidence) :
    review check_d2c63f5fc350_77 e = .complete ↔ fulfilled check_d2c63f5fc350_77 e :=
  complete_iff check_d2c63f5fc350_77 e
example : tests check_d2c63f5fc350_77 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广西壮族自治区防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb137234a5d8b
原文节选
第二十三条（节选）　重大建设工程和可能发生严重次生灾害的建设工程，应当按照国务院有关规定进行地震安全性评价，
依指定依据办理
-/
def check_1bc0869c33b6_23 : Rule := ⟨.basis, "重大建设工程和可能发生严重次生灾害的建设工程，", "按照国务院有关规定", "进行地震安全性评价"⟩
theorem rule_1bc0869c33b6_23 (e : Evidence) :
    review check_1bc0869c33b6_23 e = .complete ↔ fulfilled check_1bc0869c33b6_23 e :=
  complete_iff check_1bc0869c33b6_23 e
example : tests check_1bc0869c33b6_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广西壮族自治区非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb4b372ae1
原文节选
第二十四条（节选）　县级以上人民政府文化主管部门应当会同相关部门对濒临消失的非物质文化遗产代表性项目的代表性传承人和后继人才，
会同办理
-/
def check_f7666d3403b1_24 : Rule := ⟨.joint, "县级以上人民政府文化主管部门", "会同相关部门", "对濒临消失的非物质文化遗产代表性项目的代表性传承人和后继人才"⟩
theorem rule_f7666d3403b1_24 (e : Evidence) :
    review check_f7666d3403b1_24 e = .complete ↔ fulfilled check_f7666d3403b1_24 e :=
  complete_iff check_f7666d3403b1_24 e
example : tests check_f7666d3403b1_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广西壮族自治区预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a17666aa50f60
原文节选
第四十四条（节选）　学校撤销未成年学生处分的，应当及时销毁学生个人档案中的处分记录。
及时办理
-/
def check_7fb4ee274020_44 : Rule := ⟨.time, "学校撤销未成年学生处分的，", "及时", "销毁学生个人档案中的处分记录"⟩
theorem rule_7fb4ee274020_44 (e : Evidence) :
    review check_7fb4ee274020_44 e = .complete ↔ fulfilled check_7fb4ee274020_44 e :=
  complete_iff check_7fb4ee274020_44 e
example : tests check_7fb4ee274020_44 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广西壮族自治区高速公路条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842c5a17050065
原文节选
第二十九条（节选）　高速公路经营者应当按照国家和自治区的规定对高速公路及其附属设施的状况进行巡查，
依指定依据办理
-/
def check_a940fc36abe8_29 : Rule := ⟨.basis, "高速公路经营者", "按照国家和自治区的规定", "对高速公路及其附属设施的状况进行巡查"⟩
theorem rule_a940fc36abe8_29 (e : Evidence) :
    review check_a940fc36abe8_29 e = .complete ↔ fulfilled check_a940fc36abe8_29 e :=
  complete_iff check_a940fc36abe8_29 e
example : tests check_a940fc36abe8_29 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
