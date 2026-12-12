import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《聊城市供热条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a104f56dd2f21
原文节选
第三十六条（节选）　用户室内（含储藏室、车库等）自有供热设施和公共供热设施发生泄漏等紧急情况，对公共安全和其他用户的利益造成严重影响时，供热企业应当立即采取应急措施，
立即办理
-/
def check_4e48627bf47d_36 : Rule := ⟨.time, "用户室内（含储藏室、车库等）自有供热设施和公共供热设施发生泄漏等紧急情况，对公共安全和其他用户的利益造成严重影响时，供热企业", "立即", "采取应急措施"⟩
theorem rule_4e48627bf47d_36 (e : Evidence) :
    review check_4e48627bf47d_36 e = .complete ↔ fulfilled check_4e48627bf47d_36 e :=
  complete_iff check_4e48627bf47d_36 e
example : tests check_4e48627bf47d_36 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《聊城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d55601732d66580c097e
原文节选
第九条（节选）　调整情况应当及时向社会公布。
及时办理
-/
def check_9ff6b7dfdd39_9 : Rule := ⟨.time, "调整情况", "及时", "向社会公布"⟩
theorem rule_9ff6b7dfdd39_9 (e : Evidence) :
    review check_9ff6b7dfdd39_9 e = .complete ↔ fulfilled check_9ff6b7dfdd39_9 e :=
  complete_iff check_9ff6b7dfdd39_9 e
example : tests check_9ff6b7dfdd39_9 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《聊城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d55601732d66580c097e
原文节选
第二十条（节选）　养犬管理服务费的收取和使用情况应当定期向社会公布。
周期办理
-/
def check_9ff6b7dfdd39_20 : Rule := ⟨.period, "养犬管理服务费的收取和使用情况", "定期", "向社会公布"⟩
theorem rule_9ff6b7dfdd39_20 (e : Evidence) :
    review check_9ff6b7dfdd39_20 e = .complete ↔ fulfilled check_9ff6b7dfdd39_20 e :=
  complete_iff check_9ff6b7dfdd39_20 e
example : tests check_9ff6b7dfdd39_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《聊城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d55601732d66580c097e
原文节选
第四十一条（节选）　有关部门对养犬违法行为的行政处罚信息，应当及时告知公安机关，
及时办理
-/
def check_9ff6b7dfdd39_41 : Rule := ⟨.time, "有关部门对养犬违法行为的行政处罚信息，", "及时", "告知公安机关"⟩
theorem rule_9ff6b7dfdd39_41 (e : Evidence) :
    review check_9ff6b7dfdd39_41 e = .complete ↔ fulfilled check_9ff6b7dfdd39_41 e :=
  complete_iff check_9ff6b7dfdd39_41 e
example : tests check_9ff6b7dfdd39_41 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《聊城市危险废物污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0242f69cb7fca
原文节选
第五条（节选）　生态环境主管部门应当每年对从事危险废物污染防治工作的人员开展相关法律知识和业务技能培训。
逐年办理
-/
def check_3bbf19720111_5 : Rule := ⟨.period, "生态环境主管部门", "每年", "对从事危险废物污染防治工作的人员开展相关法律知识和业务技能培训"⟩
theorem rule_3bbf19720111_5 (e : Evidence) :
    review check_3bbf19720111_5 e = .complete ↔ fulfilled check_3bbf19720111_5 e :=
  complete_iff check_3bbf19720111_5 e
example : tests check_3bbf19720111_5 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《聊城市危险废物污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0242f69cb7fca
原文节选
第十八条（节选）　因不可抗力导致无法正常收集、接收危险废物的，应当及时告知危险废物产生单位和其他相关生产经营者，
及时办理
-/
def check_3bbf19720111_18 : Rule := ⟨.time, "因不可抗力导致无法正常收集、接收危险废物的，", "及时", "告知危险废物产生单位和其他相关生产经营者"⟩
theorem rule_3bbf19720111_18 (e : Evidence) :
    review check_3bbf19720111_18 e = .complete ↔ fulfilled check_3bbf19720111_18 e :=
  complete_iff check_3bbf19720111_18 e
example : tests check_3bbf19720111_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《聊城市历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017586fa728c4e85
原文节选
第二十五条（节选）　市、县（市、区）人民政府应当定期组织有关部门和专家，
周期办理
-/
def check_3fcc33cad437_25 : Rule := ⟨.period, "市、县（市、区）人民政府", "定期", "组织有关部门和专家"⟩
theorem rule_3fcc33cad437_25 (e : Evidence) :
    review check_3fcc33cad437_25 e = .complete ↔ fulfilled check_3fcc33cad437_25 e :=
  complete_iff check_3fcc33cad437_25 e
example : tests check_3fcc33cad437_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《聊城市城乡网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6f537105113e
原文节选
第十六条（节选）　服务管理事项清单及其动态调整情况，应当及时向社会公布。
及时办理
-/
def check_2e5a840703cc_16 : Rule := ⟨.time, "服务管理事项清单及其动态调整情况，", "及时", "向社会公布"⟩
theorem rule_2e5a840703cc_16 (e : Evidence) :
    review check_2e5a840703cc_16 e = .complete ↔ fulfilled check_2e5a840703cc_16 e :=
  complete_iff check_2e5a840703cc_16 e
example : tests check_2e5a840703cc_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《聊城市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0242d901c6ace
原文节选
第四十三条（节选）　暂时不能开工的建设用地，建设单位应当及时对裸露地面进行覆盖，
及时办理
-/
def check_f51297b3b9c9_43 : Rule := ⟨.time, "暂时不能开工的建设用地，建设单位", "及时", "对裸露地面进行覆盖"⟩
theorem rule_f51297b3b9c9_43 (e : Evidence) :
    review check_f51297b3b9c9_43 e = .complete ↔ fulfilled check_f51297b3b9c9_43 e :=
  complete_iff check_f51297b3b9c9_43 e
example : tests check_f51297b3b9c9_43 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《聊城市大运河文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0244aff346b03
原文节选
第九条（节选）　大运河文化遗产保护名录实施动态管理，新发现的大运河文化遗产，应当及时纳入保护名录。
及时办理
-/
def check_3f97e241c666_9 : Rule := ⟨.time, "大运河文化遗产保护名录实施动态管理，新发现的大运河文化遗产，", "及时", "纳入保护名录"⟩
theorem rule_3f97e241c666_9 (e : Evidence) :
    review check_3f97e241c666_9 e = .complete ↔ fulfilled check_3f97e241c666_9 e :=
  complete_iff check_3f97e241c666_9 e
example : tests check_3f97e241c666_9 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《聊城市大运河文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0244aff346b03
原文节选
第十五条（节选）　市、大运河沿线县（市、区）人民政府文化和旅游主管部门应当按照国家和省有关规定建立大运河文化遗产标识系统，
依指定依据办理
-/
def check_3f97e241c666_15 : Rule := ⟨.basis, "市、大运河沿线县（市、区）人民政府文化和旅游主管部门", "按照国家和省有关规定", "建立大运河文化遗产标识系统"⟩
theorem rule_3f97e241c666_15 (e : Evidence) :
    review check_3f97e241c666_15 e = .complete ↔ fulfilled check_3f97e241c666_15 e :=
  complete_iff check_3f97e241c666_15 e
example : tests check_3f97e241c666_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《聊城市大运河文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0244aff346b03
原文节选
第二十三条（节选）　大运河沿线县（市、区）人民政府文化和旅游主管部门应当会同应急管理、水行政、交通运输、生态环境、消防救援等相关部门编制大运河文化遗产保护应急预案，
会同办理
-/
def check_3f97e241c666_23 : Rule := ⟨.joint, "大运河沿线县（市、区）人民政府文化和旅游主管部门", "会同应急管理、水行政、交通运输、生态环境、消防救援等相关部门", "编制大运河文化遗产保护应急预案"⟩
theorem rule_3f97e241c666_23 (e : Evidence) :
    review check_3f97e241c666_23 e = .complete ↔ fulfilled check_3f97e241c666_23 e :=
  complete_iff check_3f97e241c666_23 e
example : tests check_3f97e241c666_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《聊城市户外广告设施和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a488bc3264a
原文节选
第八条（节选）　市、县（市）城市管理（综合行政执法）部门应当会同同级住房城乡建设、交通运输、水行政等相关部门编制户外广告设施和招牌设置专项规划（以下简称专项规划），
会同办理
-/
def check_6686af0e959d_8 : Rule := ⟨.joint, "市、县（市）城市管理（综合行政执法）部门", "会同同级住房城乡建设、交通运输、水行政等相关部门", "编制户外广告设施和招牌设置专项规划（以下简称专项规划）"⟩
theorem rule_6686af0e959d_8 (e : Evidence) :
    review check_6686af0e959d_8 e = .complete ↔ fulfilled check_6686af0e959d_8 e :=
  complete_iff check_6686af0e959d_8 e
example : tests check_6686af0e959d_8 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《聊城市户外广告设施和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a488bc3264a
原文节选
第十条（节选）　城市管理（综合行政执法）部门、广告业行业协会应当免费向公众提供设置方案方面的咨询服务。
免费办理
-/
def check_6686af0e959d_10 : Rule := ⟨.free, "城市管理（综合行政执法）部门、广告业行业协会", "免费", "向公众提供设置方案方面的咨询服务"⟩
theorem rule_6686af0e959d_10 (e : Evidence) :
    review check_6686af0e959d_10 e = .complete ↔ fulfilled check_6686af0e959d_10 e :=
  complete_iff check_6686af0e959d_10 e
example : tests check_6686af0e959d_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《聊城市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a02430e3606adc
原文节选
第二十五条（节选）　志愿服务组织安排志愿者参与志愿服务活动，应当如实记录相关信息，
如实提供
-/
def check_fe26c23acc48_25 : Rule := ⟨.truthful, "志愿服务组织安排志愿者参与志愿服务活动，", "如实", "记录相关信息"⟩
theorem rule_fe26c23acc48_25 (e : Evidence) :
    review check_fe26c23acc48_25 e = .complete ↔ fulfilled check_fe26c23acc48_25 e :=
  complete_iff check_fe26c23acc48_25 e
example : tests check_fe26c23acc48_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《聊城市文物保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8945017b6280f56c093e
原文节选
第二十九条（节选）　对濒危革命文物应当及时组织抢救修复，
及时办理
-/
def check_306def16cd77_29 : Rule := ⟨.time, "对濒危革命文物", "及时", "组织抢救修复"⟩
theorem rule_306def16cd77_29 (e : Evidence) :
    review check_306def16cd77_29 e = .complete ↔ fulfilled check_306def16cd77_29 e :=
  complete_iff check_306def16cd77_29 e
example : tests check_306def16cd77_29 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《聊城市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0a8040dfd6830
原文节选
第四十五条（节选）　特殊水体水域内机动船舶应当按照国家规定设置集油或者油水分离装置和废弃物收集装置。
依指定依据办理
-/
def check_c05b328b2e02_45 : Rule := ⟨.basis, "特殊水体水域内机动船舶", "按照国家规定", "设置集油或者油水分离装置和废弃物收集装置"⟩
theorem rule_c05b328b2e02_45 (e : Evidence) :
    review check_c05b328b2e02_45 e = .complete ↔ fulfilled check_c05b328b2e02_45 e :=
  complete_iff check_c05b328b2e02_45 e
example : tests check_c05b328b2e02_45 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《聊城市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a450bdd2611
原文节选
第十条（节选）　已达到报废标准的机动车，其所有人应当及时办理机动车注销登记。
及时办理
-/
def check_c558358b5288_10 : Rule := ⟨.time, "已达到报废标准的机动车，其所有人", "及时", "办理机动车注销登记"⟩
theorem rule_c558358b5288_10 (e : Evidence) :
    review check_c558358b5288_10 e = .complete ↔ fulfilled check_c558358b5288_10 e :=
  complete_iff check_c558358b5288_10 e
example : tests check_c558358b5288_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《聊城市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a450bdd2611
原文节选
第五十四条（节选）　市、县（市、区）人民政府应当向社会公开重大道路交通安全突发事件的应急预案、预警信息及应对情况，
社会公开
-/
def check_c558358b5288_54 : Rule := ⟨.publicNotice, "市、县（市、区）人民政府", "向社会", "公开重大道路交通安全突发事件的应急预案、预警信息及应对情况"⟩
theorem rule_c558358b5288_54 (e : Evidence) :
    review check_c558358b5288_54 e = .complete ↔ fulfilled check_c558358b5288_54 e :=
  complete_iff check_c558358b5288_54 e
example : tests check_c558358b5288_54 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
