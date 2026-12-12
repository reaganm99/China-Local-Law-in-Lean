import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《白银市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181798d809101799dcd62980c9b
原文节选
第八条（节选）　城市管理综合执法、公安、农业农村、市场监管、卫生健康等相关部门应当向社会公布举报、投诉方式，
社会公开
-/
def check_c6cc90aee13c_8 : Rule := ⟨.publicNotice, "城市管理综合执法、公安、农业农村、市场监管、卫生健康等相关部门", "向社会", "公布举报、投诉方式"⟩
theorem rule_c6cc90aee13c_8 (e : Evidence) :
    review check_c6cc90aee13c_8 e = .complete ↔ fulfilled check_c6cc90aee13c_8 e :=
  complete_iff check_c6cc90aee13c_8 e
example : tests check_c6cc90aee13c_8 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《白银市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181798d809101799dcd62980c9b
原文节选
第二十二条（节选）　智能犬牌、电子标识损毁或者遗失的，养犬人应当及时申请补发、补植。
及时办理
-/
def check_c6cc90aee13c_22 : Rule := ⟨.time, "智能犬牌、电子标识损毁或者遗失的，养犬人", "及时", "申请补发、补植"⟩
theorem rule_c6cc90aee13c_22 (e : Evidence) :
    review check_c6cc90aee13c_22 e = .complete ↔ fulfilled check_c6cc90aee13c_22 e :=
  complete_iff check_c6cc90aee13c_22 e
example : tests check_c6cc90aee13c_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《白银市城市绿地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bd220154b5d2f
原文节选
第九条（节选）　城市绿地行政主管部门应当向社会公布投诉和举报方式，
社会公开
-/
def check_096385870b5a_9 : Rule := ⟨.publicNotice, "城市绿地行政主管部门", "向社会", "公布投诉和举报方式"⟩
theorem rule_096385870b5a_9 (e : Evidence) :
    review check_096385870b5a_9 e = .complete ↔ fulfilled check_096385870b5a_9 e :=
  complete_iff check_096385870b5a_9 e
example : tests check_096385870b5a_9 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《白银市城镇再生水利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b3453d0da1d79
原文节选
第三十一条（节选）　需要开展节水评价的项目，或者建设项目新增取水的，应当按照国家有关规定对再生水利用进行论证。
依指定依据办理
-/
def check_fb37517ae2c8_31 : Rule := ⟨.basis, "需要开展节水评价的项目，或者建设项目新增取水的，", "按照国家有关规定", "对再生水利用进行论证"⟩
theorem rule_fb37517ae2c8_31 (e : Evidence) :
    review check_fb37517ae2c8_31 e = .complete ↔ fulfilled check_fb37517ae2c8_31 e :=
  complete_iff check_fb37517ae2c8_31 e
example : tests check_fb37517ae2c8_31 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《白银市民情直通平台诉求办理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193dc87da6e6098
原文节选
第十二条（节选）　承办单位对明确不属于其职责范围的诉求，应当及时向平台说明情况并申请退回。
及时办理
-/
def check_6a8630801f77_12 : Rule := ⟨.time, "承办单位对明确不属于其职责范围的诉求，", "及时", "向平台说明情况并申请退回"⟩
theorem rule_6a8630801f77_12 (e : Evidence) :
    review check_6a8630801f77_12 e = .complete ↔ fulfilled check_6a8630801f77_12 e :=
  complete_iff check_6a8630801f77_12 e
example : tests check_6a8630801f77_12 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《白银市烟花爆竹燃放管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a042667d4a0d9d
原文节选
第九条（节选）　属于其他部门职责的应当及时告知举报人。
及时办理
-/
def check_94a975a4974d_9 : Rule := ⟨.time, "属于其他部门职责的", "及时", "告知举报人"⟩
theorem rule_94a975a4974d_9 (e : Evidence) :
    review check_94a975a4974d_9 e = .complete ↔ fulfilled check_94a975a4974d_9 e :=
  complete_iff check_94a975a4974d_9 e
example : tests check_94a975a4974d_9 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《白银市祖厉河流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04262b67d0d76
原文节选
第三十四条（节选）　市人民政府、祖厉河流域县级人民政府水行政主管部门，应当会同生态环境、自然资源、住房和城乡建设、农业农村等主管部门建立水环境监测网络体系，
会同办理
-/
def check_0dfddc58cb18_34 : Rule := ⟨.joint, "市人民政府、祖厉河流域县级人民政府水行政主管部门，", "会同生态环境、自然资源、住房和城乡建设、农业农村等主管部门", "建立水环境监测网络体系"⟩
theorem rule_0dfddc58cb18_34 (e : Evidence) :
    review check_0dfddc58cb18_34 e = .complete ↔ fulfilled check_0dfddc58cb18_34 e :=
  complete_iff check_0dfddc58cb18_34 e
example : tests check_0dfddc58cb18_34 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《白银市祖厉河流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04262b67d0d76
原文节选
第三十六条（节选）　企业事业单位和其他生产经营者应当按照国家有关规定制定突发生态环境事件应急预案，
依指定依据办理
-/
def check_0dfddc58cb18_36 : Rule := ⟨.basis, "企业事业单位和其他生产经营者", "按照国家有关规定", "制定突发生态环境事件应急预案"⟩
theorem rule_0dfddc58cb18_36 (e : Evidence) :
    review check_0dfddc58cb18_36 e = .complete ↔ fulfilled check_0dfddc58cb18_36 e :=
  complete_iff check_0dfddc58cb18_36 e
example : tests check_0dfddc58cb18_36 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《白银市黄河文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1a587dae03faf
原文节选
第十条（节选）　市、县（区）人民政府文化和旅游主管部门应当会同有关部门开展黄河文化研究，
会同办理
-/
def check_4f6fbe856662_10 : Rule := ⟨.joint, "市、县（区）人民政府文化和旅游主管部门", "会同有关部门", "开展黄河文化研究"⟩
theorem rule_4f6fbe856662_10 (e : Evidence) :
    review check_4f6fbe856662_10 e = .complete ↔ fulfilled check_4f6fbe856662_10 e :=
  complete_iff check_4f6fbe856662_10 e
example : tests check_4f6fbe856662_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《白银市黄河文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1a587dae03faf
原文节选
第五十三条（节选）　市、县（区）人民政府文化和旅游主管部门应当会同有关部门依照法律法规和国家规定对本行政区域内黄河文化保护工作实施监督检查，
会同办理
-/
def check_4f6fbe856662_53 : Rule := ⟨.joint, "市、县（区）人民政府文化和旅游主管部门", "会同有关部门", "依照法律法规和国家规定对本行政区域内黄河文化保护工作实施监督检查"⟩
theorem rule_4f6fbe856662_53 (e : Evidence) :
    review check_4f6fbe856662_53 e = .complete ↔ fulfilled check_4f6fbe856662_53 e :=
  complete_iff check_4f6fbe856662_53 e
example : tests check_4f6fbe856662_53 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
