import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《邢台市古树名木保护规定》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eca3366a73e98
原文节选
第二十一条（节选）　任何单位、个人不得实施下列损害古树名木及其生长环境的行为：（一）买卖、运输、加工非法采伐、移植的古树名木；（二）挖根、剥损树皮、过度修剪枝干；
按引导语核对前两项禁止事项
-/
def check_5a1d8e80f35b_21 : Rule :=
  ⟨"任何单位、个人不得实施下列损害古树名木及其生长环境的行为", .ban, "买卖、运输、加工非法采伐、移植的古树名木", "挖根、剥损树皮、过度修剪枝干"⟩
theorem rule_5a1d8e80f35b_21 (e : Evidence) (i : Position) :
    review check_5a1d8e80f35b_21 e i = .prohibited ↔
    e.applies check_5a1d8e80f35b_21 i (words check_5a1d8e80f35b_21 i) = .yes ∧
    e.fact check_5a1d8e80f35b_21 i (words check_5a1d8e80f35b_21 i) = .yes :=
  positive_iff check_5a1d8e80f35b_21 e i
example : tests check_5a1d8e80f35b_21 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《邢台市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab019781f445150fcc
原文节选
第十条（节选）　地方性法规一般采用条例、实施办法、规定、决定、规则等名称：（一）对某一事项进行比较全面、系统规定的，一般采用条例；（二）为贯彻实施上位法进行具体、详细规定的，一般采用实施办法；
按引导语核对前两项的归属
-/
def check_fa1053320658_10 : Rule :=
  ⟨"地方性法规一般采用条例、实施办法、规定、决定、规则等名称", .member, "对某一事项进行比较全面、系统规定的，一般采用条例", "为贯彻实施上位法进行具体、详细规定的，一般采用实施办法"⟩
theorem rule_fa1053320658_10 (e : Evidence) (i : Position) :
    review check_fa1053320658_10 e i = .listed ↔
    e.applies check_fa1053320658_10 i (words check_fa1053320658_10 i) = .yes ∧
    e.fact check_fa1053320658_10 i (words check_fa1053320658_10 i) = .yes :=
  positive_iff check_fa1053320658_10 e i
example : tests check_fa1053320658_10 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《邢台市城乡生活垃圾处理一体化管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01688352e3d11988
原文节选
第四十条（节选）　违反本条例规定，有下列情形之一的，由公安机关依照《中华人民共和国治安管理处罚法》处理；涉嫌犯罪的，依法移送司法机关追究刑事责任：（一）妨碍、阻挠生活垃圾管理监督检查工作的；（二）妨碍环卫工人正常保洁作业的；
按引导语核对前两项的归属
-/
def check_46c7c08395e7_40 : Rule :=
  ⟨"违反本条例规定，有下列情形之一的，由公安机关依照《中华人民共和国治安管理处罚法》处理；涉嫌犯罪的，依法移送司法机关追究刑事责任", .member, "妨碍、阻挠生活垃圾管理监督检查工作的", "妨碍环卫工人正常保洁作业的"⟩
theorem rule_46c7c08395e7_40 (e : Evidence) (i : Position) :
    review check_46c7c08395e7_40 e i = .listed ↔
    e.applies check_46c7c08395e7_40 i (words check_46c7c08395e7_40 i) = .yes ∧
    e.fact check_46c7c08395e7_40 i (words check_46c7c08395e7_40 i) = .yes :=
  positive_iff check_46c7c08395e7_40 e i
example : tests check_46c7c08395e7_40 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《邢台市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187b736cc582548
原文节选
第四十三条（节选）　禁止下列影响公共场所环境卫生的行为:（一）随地吐痰、便溺；（二）乱丢瓜果皮核、纸屑、烟头、口香糖、饮料罐、塑料袋、包装袋（盒、箱）等废弃物；
按引导语核对前两项禁止事项
-/
def check_b29cbe1416e3_43 : Rule :=
  ⟨"禁止下列影响公共场所环境卫生的行为", .ban, "随地吐痰、便溺", "乱丢瓜果皮核、纸屑、烟头、口香糖、饮料罐、塑料袋、包装袋（盒、箱）等废弃物"⟩
theorem rule_b29cbe1416e3_43 (e : Evidence) (i : Position) :
    review check_b29cbe1416e3_43 e i = .prohibited ↔
    e.applies check_b29cbe1416e3_43 i (words check_b29cbe1416e3_43 i) = .yes ∧
    e.fact check_b29cbe1416e3_43 i (words check_b29cbe1416e3_43 i) = .yes :=
  positive_iff check_b29cbe1416e3_43 e i
example : tests check_b29cbe1416e3_43 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《邢台市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a02cc727f43b5
原文节选
第五十六条（节选）　政务服务机构和行业主管部门及其工作人员在审管联动工作中，有下列行为之一，情节轻微的，由其行政主管部门或者监察机关责令改正；情节严重的，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：（一）在审管联动工作中拒绝、推诿、拖延履行法定职责的；（二）在审管联动工作中无正当理由未将许可信息、监管信息、法律法规文件等相关信息推送有关部门或者未按规定时间、内容推送，造成严重后果的；
按引导语核对前两项的归属
-/
def check_f181d0377f91_56 : Rule :=
  ⟨"政务服务机构和行业主管部门及其工作人员在审管联动工作中，有下列行为之一，情节轻微的，由其行政主管部门或者监察机关责令改正；情节严重的，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任", .member, "在审管联动工作中拒绝、推诿、拖延履行法定职责的", "在审管联动工作中无正当理由未将许可信息、监管信息、法律法规文件等相关信息推送有关部门或者未按规定时间、内容推送，造成严重后果的"⟩
theorem rule_f181d0377f91_56 (e : Evidence) (i : Position) :
    review check_f181d0377f91_56 e i = .listed ↔
    e.applies check_f181d0377f91_56 i (words check_f181d0377f91_56 i) = .yes ∧
    e.fact check_f181d0377f91_56 i (words check_f181d0377f91_56 i) = .yes :=
  positive_iff check_f181d0377f91_56 e i
example : tests check_f181d0377f91_56 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《邢台市河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601657a64f9a30aab
原文节选
第二十条（节选）　从事河道采砂活动，应当遵守以下规定：（一）按河道采砂许可证规定的开采地点、期限、范围、深度、作业方式采砂；（二）及时转运、清除或者复平砂石料和弃料堆体及采砂坑道，汛期不得在河床堆放砂石料；
按引导语核对前两项的归属
-/
def check_f451e0e16617_20 : Rule :=
  ⟨"从事河道采砂活动，应当遵守以下规定", .member, "按河道采砂许可证规定的开采地点、期限、范围、深度、作业方式采砂", "及时转运、清除或者复平砂石料和弃料堆体及采砂坑道，汛期不得在河床堆放砂石料"⟩
theorem rule_f451e0e16617_20 (e : Evidence) (i : Position) :
    review check_f451e0e16617_20 e i = .listed ↔
    e.applies check_f451e0e16617_20 i (words check_f451e0e16617_20 i) = .yes ∧
    e.fact check_f451e0e16617_20 i (words check_f451e0e16617_20 i) = .yes :=
  positive_iff check_f451e0e16617_20 e i
example : tests check_f451e0e16617_20 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《邢台市百泉泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab019781f1bfad0f96
原文节选
第四十五条（节选）　本条例下列用语的含义是：（一）本条例所称泉水补给区是指含水层出露或接近地表接受大气降水和地表水等入渗补给的地区。（二）本条例所称泉水径流区是指含水层的地下水从补给区至排泄区的径流范围。
按引导语核对前两项的归属
-/
def check_256c269c871b_45 : Rule :=
  ⟨"本条例下列用语的含义是", .member, "本条例所称泉水补给区是指含水层出露或接近地表接受大气降水和地表水等入渗补给的地区", "本条例所称泉水径流区是指含水层的地下水从补给区至排泄区的径流范围"⟩
theorem rule_256c269c871b_45 (e : Evidence) (i : Position) :
    review check_256c269c871b_45 e i = .listed ↔
    e.applies check_256c269c871b_45 i (words check_256c269c871b_45 i) = .yes ∧
    e.fact check_256c269c871b_45 i (words check_256c269c871b_45 i) = .yes :=
  positive_iff check_256c269c871b_45 e i
example : tests check_256c269c871b_45 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《邢台市社会信用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818180929401818aa15b876041
原文节选
第二十一条（节选）　依据本市地方性法规设列的严重失信主体名单，应当严格限制在下列领域：（一）严重危害人民群众身体健康和生命安全的；（二）严重破坏市场公平竞争秩序和社会正常秩序的；
按引导语核对前两项的归属
-/
def check_14e16e130e0d_21 : Rule :=
  ⟨"依据本市地方性法规设列的严重失信主体名单，应当严格限制在下列领域", .member, "严重危害人民群众身体健康和生命安全的", "严重破坏市场公平竞争秩序和社会正常秩序的"⟩
theorem rule_14e16e130e0d_21 (e : Evidence) (i : Position) :
    review check_14e16e130e0d_21 e i = .listed ↔
    e.applies check_14e16e130e0d_21 i (words check_14e16e130e0d_21 i) = .yes ∧
    e.fact check_14e16e130e0d_21 i (words check_14e16e130e0d_21 i) = .yes :=
  positive_iff check_14e16e130e0d_21 e i
example : tests check_14e16e130e0d_21 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《邢台市社会信用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818180929401818aa15b876041
原文节选
第二十八条（节选）　查询和使用自然人个人信息的，不得超出履行法定职责所必需的范围和限度：（一）实施行政许可、行政检查、监督抽验和行政处罚裁量；（二）政府采购、招标投标、政策扶持、资金和项目支持、科研管理、审计等；
按引导语核对前两项的归属
-/
def check_14e16e130e0d_28 : Rule :=
  ⟨"查询和使用自然人个人信息的，不得超出履行法定职责所必需的范围和限度", .member, "实施行政许可、行政检查、监督抽验和行政处罚裁量", "政府采购、招标投标、政策扶持、资金和项目支持、科研管理、审计等"⟩
theorem rule_14e16e130e0d_28 (e : Evidence) (i : Position) :
    review check_14e16e130e0d_28 e i = .listed ↔
    e.applies check_14e16e130e0d_28 i (words check_14e16e130e0d_28 i) = .yes ∧
    e.fact check_14e16e130e0d_28 i (words check_14e16e130e0d_28 i) = .yes :=
  positive_iff check_14e16e130e0d_28 e i
example : tests check_14e16e130e0d_28 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《邢台市社会信用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818180929401818aa15b876041
原文节选
第四十六条（节选）　市、县级国家机关和法律、法规授权的具有管理公共事务职能的组织及其工作人员违反本条例规定，有下列行为之一的，由社会信用主管部门或者法律、法规规定的部门责令改正；情节严重的，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：（一）未按照规定编制公共信用信息目录的；（二）未履行报送、归集和披露信用信息职责的；
按引导语核对前两项的归属
-/
def check_14e16e130e0d_46 : Rule :=
  ⟨"市、县级国家机关和法律、法规授权的具有管理公共事务职能的组织及其工作人员违反本条例规定，有下列行为之一的，由社会信用主管部门或者法律、法规规定的部门责令改正；情节严重的，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任", .member, "未按照规定编制公共信用信息目录的", "未履行报送、归集和披露信用信息职责的"⟩
theorem rule_14e16e130e0d_46 (e : Evidence) (i : Position) :
    review check_14e16e130e0d_46 e i = .listed ↔
    e.applies check_14e16e130e0d_46 i (words check_14e16e130e0d_46 i) = .yes ∧
    e.fact check_14e16e130e0d_46 i (words check_14e16e130e0d_46 i) = .yes :=
  positive_iff check_14e16e130e0d_46 e i
example : tests check_14e16e130e0d_46 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
