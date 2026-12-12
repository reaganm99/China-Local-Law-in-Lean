import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《遵义市农村公路管理养护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0199099586962ce0
原文节选
第二十二条（节选）　发现农村公路坍塌、坑槽、隆起等损毁的，应当及时设置警示标志，
及时办理
-/
def check_be816bd445be_22 : Rule := ⟨.time, "发现农村公路坍塌、坑槽、隆起等损毁的，", "及时", "设置警示标志"⟩
theorem rule_be816bd445be_22 (e : Evidence) :
    review check_be816bd445be_22 e = .complete ↔ fulfilled check_be816bd445be_22 e :=
  complete_iff check_be816bd445be_22 e
example : tests check_be816bd445be_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《遵义市农村公路管理养护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0199099586962ce0
原文节选
第二十三条（节选）　县级人民政府交通运输主管部门、公安机关交通管理部门巡查发现或者接到报告，因发生交通事故造成农村公路、公路附属设施损坏的，应当及时赶到事故现场，
及时办理
-/
def check_be816bd445be_23 : Rule := ⟨.time, "县级人民政府交通运输主管部门、公安机关交通管理部门巡查发现或者接到报告，因发生交通事故造成农村公路、公路附属设施损坏的，", "及时", "赶到事故现场"⟩
theorem rule_be816bd445be_23 (e : Evidence) :
    review check_be816bd445be_23 e = .complete ↔ fulfilled check_be816bd445be_23 e :=
  complete_iff check_be816bd445be_23 e
example : tests check_be816bd445be_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《遵义市城镇燃气安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192c2a9b8046deb
原文节选
第十七条（节选）　因施工不当造成燃气设施损坏的，建设单位和施工单位应当立即采取紧急保护措施，
立即办理
-/
def check_4d130ce14541_17 : Rule := ⟨.time, "因施工不当造成燃气设施损坏的，建设单位和施工单位", "立即", "采取紧急保护措施"⟩
theorem rule_4d130ce14541_17 (e : Evidence) :
    review check_4d130ce14541_17 e = .complete ↔ fulfilled check_4d130ce14541_17 e :=
  complete_iff check_4d130ce14541_17 e
example : tests check_4d130ce14541_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《遵义市城镇燃气安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192c2a9b8046deb
原文节选
第三十二条（节选）　任何单位和个人发现燃气安全事故或者燃气安全事故隐患等情况，应当立即告知燃气经营者，
立即办理
-/
def check_4d130ce14541_32 : Rule := ⟨.time, "任何单位和个人发现燃气安全事故或者燃气安全事故隐患等情况，", "立即", "告知燃气经营者"⟩
theorem rule_4d130ce14541_32 (e : Evidence) :
    review check_4d130ce14541_32 e = .complete ↔ fulfilled check_4d130ce14541_32 e :=
  complete_iff check_4d130ce14541_32 e
example : tests check_4d130ce14541_32 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《遵义市城镇燃气安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192c2a9b8046deb
原文节选
第三十三条（节选）　劝阻、制止无效的，应当立即告知管道燃气经营者，
立即办理
-/
def check_4d130ce14541_33 : Rule := ⟨.time, "劝阻、制止无效的，", "立即", "告知管道燃气经营者"⟩
theorem rule_4d130ce14541_33 (e : Evidence) :
    review check_4d130ce14541_33 e = .complete ↔ fulfilled check_4d130ce14541_33 e :=
  complete_iff check_4d130ce14541_33 e
example : tests check_4d130ce14541_33 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《遵义市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a17c7e10180260
原文节选
第二十四条（节选）　居家养老服务组织应当定期开展居家养老服务从业人员职业道德和心理健康教育培训；
周期办理
-/
def check_512b1c21eed5_24 : Rule := ⟨.period, "居家养老服务组织", "定期", "开展居家养老服务从业人员职业道德和心理健康教育培训"⟩
theorem rule_512b1c21eed5_24 (e : Evidence) :
    review check_512b1c21eed5_24 e = .complete ↔ fulfilled check_512b1c21eed5_24 e :=
  complete_iff check_512b1c21eed5_24 e
example : tests check_512b1c21eed5_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《遵义市市辖区集中式饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069e93d6c016d
原文节选
第二十八条（节选）　对在市辖区集中式饮用水水源保护区、准保护区内不能确定责任者的污染源，所在地市辖区人民政府应当及时组织有关部门、单位依法予以处理。
及时办理
-/
def check_45ea263bbe27_28 : Rule := ⟨.time, "对在市辖区集中式饮用水水源保护区、准保护区内不能确定责任者的污染源，所在地市辖区人民政府", "及时", "组织有关部门、单位依法予以处理"⟩
theorem rule_45ea263bbe27_28 (e : Evidence) :
    review check_45ea263bbe27_28 e = .complete ↔ fulfilled check_45ea263bbe27_28 e :=
  complete_iff check_45ea263bbe27_28 e
example : tests check_45ea263bbe27_28 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《遵义市海龙屯保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101636310fa742e12
原文节选
第十八条（节选）　海龙屯管理机构发现可能危及海龙屯文物本体安全和破坏其历史风貌及自然环境的情况，应当及时采取措施予以保护，
及时办理
-/
def check_8fba0bbacc4f_18 : Rule := ⟨.time, "海龙屯管理机构发现可能危及海龙屯文物本体安全和破坏其历史风貌及自然环境的情况，", "及时", "采取措施予以保护"⟩
theorem rule_8fba0bbacc4f_18 (e : Evidence) :
    review check_8fba0bbacc4f_18 e = .complete ↔ fulfilled check_8fba0bbacc4f_18 e :=
  complete_iff check_8fba0bbacc4f_18 e
example : tests check_8fba0bbacc4f_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《遵义市湘江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069e8acb30167
原文节选
第七条（节选）　市人民政府水行政主管部门应当会同其他有关部门编制湘江水资源保护规划和河湖岸线利用管理规划，
会同办理
-/
def check_1c72648fcff6_7 : Rule := ⟨.joint, "市人民政府水行政主管部门", "会同其他有关部门", "编制湘江水资源保护规划和河湖岸线利用管理规划"⟩
theorem rule_1c72648fcff6_7 (e : Evidence) :
    review check_1c72648fcff6_7 e = .complete ↔ fulfilled check_1c72648fcff6_7 e :=
  complete_iff check_1c72648fcff6_7 e
example : tests check_1c72648fcff6_7 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《遵义市湘江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069e8acb30167
原文节选
第三十条（节选）　湘江河湖水域的漂浮物、沉积物，应当及时清理和无害化处理。
及时办理
-/
def check_1c72648fcff6_30 : Rule := ⟨.time, "湘江河湖水域的漂浮物、沉积物，", "及时", "清理和无害化处理"⟩
theorem rule_1c72648fcff6_30 (e : Evidence) :
    review check_1c72648fcff6_30 e = .complete ↔ fulfilled check_1c72648fcff6_30 e :=
  complete_iff check_1c72648fcff6_30 e
example : tests check_1c72648fcff6_30 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《遵义市湘江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069e8acb30167
原文节选
第五十二条（节选）　对湘江河湖应当定期采取截污、清淤、绿化、岸线整治、植被恢复等措施，
周期办理
-/
def check_1c72648fcff6_52 : Rule := ⟨.period, "对湘江河湖", "定期", "采取截污、清淤、绿化、岸线整治、植被恢复等措施"⟩
theorem rule_1c72648fcff6_52 (e : Evidence) :
    review check_1c72648fcff6_52 e = .complete ↔ fulfilled check_1c72648fcff6_52 e :=
  complete_iff check_1c72648fcff6_52 e
example : tests check_1c72648fcff6_52 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《遵义市红色文化遗存保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b87b46b1a6730
原文节选
第九条（节选）　市、县级文化和旅游（文物）部门应当会同党史、档案、退役军人事务、住房城乡建设、农业农村等部门组织开展红色文化遗存普查和专项调查，
会同办理
-/
def check_450d4ff73c7e_9 : Rule := ⟨.joint, "市、县级文化和旅游（文物）部门", "会同党史、档案、退役军人事务、住房城乡建设、农业农村等部门", "组织开展红色文化遗存普查和专项调查"⟩
theorem rule_450d4ff73c7e_9 (e : Evidence) :
    review check_450d4ff73c7e_9 e = .complete ↔ fulfilled check_450d4ff73c7e_9 e :=
  complete_iff check_450d4ff73c7e_9 e
example : tests check_450d4ff73c7e_9 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《遵义市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d112bcf150e65
原文节选
第十六条（节选）　村（居）民委员会巡查发现违法建设，或者物业服务企业在其服务区域内发现违法建设的，应当立即予以劝阻和制止，
立即办理
-/
def check_a47651b214d0_16 : Rule := ⟨.time, "村（居）民委员会巡查发现违法建设，或者物业服务企业在其服务区域内发现违法建设的，", "立即", "予以劝阻和制止"⟩
theorem rule_a47651b214d0_16 (e : Evidence) :
    review check_a47651b214d0_16 e = .complete ↔ fulfilled check_a47651b214d0_16 e :=
  complete_iff check_a47651b214d0_16 e
example : tests check_a47651b214d0_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
