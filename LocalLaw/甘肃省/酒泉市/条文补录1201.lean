import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《酒泉市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bac9ec8252a1e
原文节选
第三十一条（节选）　发生安全事故时，物业服务人在采取必要应急措施的同时，应当及时向有关行政管理部门报告，
及时办理
-/
def check_a0ee6a018fa7_31 : Rule := ⟨.time, "发生安全事故时，物业服务人在采取必要应急措施的同时，", "及时", "向有关行政管理部门报告"⟩
theorem rule_a0ee6a018fa7_31 (e : Evidence) :
    review check_a0ee6a018fa7_31 e = .complete ↔ fulfilled check_a0ee6a018fa7_31 e :=
  complete_iff check_a0ee6a018fa7_31 e
example : tests check_a0ee6a018fa7_31 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《酒泉市农田防护林保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a47a05da8779a
原文节选
第四条（节选）　有关部门应当向社会公布接受投诉、举报的方式，
社会公开
-/
def check_e13c6e9a5fe4_4 : Rule := ⟨.publicNotice, "有关部门", "向社会", "公布接受投诉、举报的方式"⟩
theorem rule_e13c6e9a5fe4_4 (e : Evidence) :
    review check_e13c6e9a5fe4_4 e = .complete ↔ fulfilled check_e13c6e9a5fe4_4 e :=
  complete_iff check_e13c6e9a5fe4_4 e
example : tests check_e13c6e9a5fe4_4 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《酒泉市农田防护林保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a47a05da8779a
原文节选
第十一条（节选）　市、县（市、区）林业和草原主管部门应当会同自然资源、农业农村、水务、交通运输等部门编制本行政区域内农田防护林建设、管理和保护专项规划。
会同办理
-/
def check_e13c6e9a5fe4_11 : Rule := ⟨.joint, "市、县（市、区）林业和草原主管部门", "会同自然资源、农业农村、水务、交通运输等部门", "编制本行政区域内农田防护林建设、管理和保护专项规划"⟩
theorem rule_e13c6e9a5fe4_11 (e : Evidence) :
    review check_e13c6e9a5fe4_11 e = .complete ↔ fulfilled check_e13c6e9a5fe4_11 e :=
  complete_iff check_e13c6e9a5fe4_11 e
example : tests check_e13c6e9a5fe4_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《酒泉市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056b0ec133f34
原文节选
第二十二条（节选）　建筑垃圾消纳场的选址，应当向社会公开征求意见，
社会公开
-/
def check_331d1c6e4aec_22 : Rule := ⟨.publicNotice, "建筑垃圾消纳场的选址，", "向社会", "公开征求意见"⟩
theorem rule_331d1c6e4aec_22 (e : Evidence) :
    review check_331d1c6e4aec_22 e = .complete ↔ fulfilled check_331d1c6e4aec_22 e :=
  complete_iff check_331d1c6e4aec_22 e
example : tests check_331d1c6e4aec_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《酒泉市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056b0ec133f34
原文节选
第三十五条（节选）　市、县（市、区）人民政府住房和城乡建设主管部门应当会同城市管理、公安、自然资源、交通运输、生态环境、水务等部门建立执法联动机制，
会同办理
-/
def check_331d1c6e4aec_35 : Rule := ⟨.joint, "市、县（市、区）人民政府住房和城乡建设主管部门", "会同城市管理、公安、自然资源、交通运输、生态环境、水务等部门", "建立执法联动机制"⟩
theorem rule_331d1c6e4aec_35 (e : Evidence) :
    review check_331d1c6e4aec_35 e = .complete ↔ fulfilled check_331d1c6e4aec_35 e :=
  complete_iff check_331d1c6e4aec_35 e
example : tests check_331d1c6e4aec_35 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《酒泉市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056b0ec133f34
原文节选
第三十七条（节选）　市、县（市、区）人民政府住房和城乡建设主管部门应当会同有关部门建立建筑垃圾处置监督管理信息平台，
会同办理
-/
def check_331d1c6e4aec_37 : Rule := ⟨.joint, "市、县（市、区）人民政府住房和城乡建设主管部门", "会同有关部门", "建立建筑垃圾处置监督管理信息平台"⟩
theorem rule_331d1c6e4aec_37 (e : Evidence) :
    review check_331d1c6e4aec_37 e = .complete ↔ fulfilled check_331d1c6e4aec_37 e :=
  complete_iff check_331d1c6e4aec_37 e
example : tests check_331d1c6e4aec_37 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《酒泉市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056b3e8bb741a
原文节选
第十一条（节选）　从事房屋建筑、市政基础设施建设、河道整治以及建（构）筑物拆除等施工单位，应当按照有关规定使用扬尘污染防治费用，
依指定依据办理
-/
def check_7b82deb6ddfb_11 : Rule := ⟨.basis, "从事房屋建筑、市政基础设施建设、河道整治以及建（构）筑物拆除等施工单位，", "按照有关规定", "使用扬尘污染防治费用"⟩
theorem rule_7b82deb6ddfb_11 (e : Evidence) :
    review check_7b82deb6ddfb_11 e = .complete ↔ fulfilled check_7b82deb6ddfb_11 e :=
  complete_iff check_7b82deb6ddfb_11 e
example : tests check_7b82deb6ddfb_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《酒泉市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818191d44a320191d47a8c380293
原文节选
第十九条（节选）　公共场所经营管理单位应当按照有关规定配备爱心座椅、轮椅、母婴室、急救设备等便民设施，
依指定依据办理
-/
def check_59343dd7948c_19 : Rule := ⟨.basis, "公共场所经营管理单位", "按照有关规定", "配备爱心座椅、轮椅、母婴室、急救设备等便民设施"⟩
theorem rule_59343dd7948c_19 (e : Evidence) :
    review check_59343dd7948c_19 e = .complete ↔ fulfilled check_59343dd7948c_19 e :=
  complete_iff check_59343dd7948c_19 e
example : tests check_59343dd7948c_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《酒泉市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056b45e80324c
原文节选
第十条（节选）　有关部门应当向社会公布接受投诉、举报的方式，
社会公开
-/
def check_dd769864939c_10 : Rule := ⟨.publicNotice, "有关部门", "向社会", "公布接受投诉、举报的方式"⟩
theorem rule_dd769864939c_10 (e : Evidence) :
    review check_dd769864939c_10 e = .complete ↔ fulfilled check_dd769864939c_10 e :=
  complete_iff check_dd769864939c_10 e
example : tests check_dd769864939c_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《酒泉市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056b45e80324c
原文节选
第四十四条（节选）　扣留电动自行车应当当场出具凭证，
当场办理
-/
def check_dd769864939c_44 : Rule := ⟨.time, "扣留电动自行车", "当场", "出具凭证"⟩
theorem rule_dd769864939c_44 (e : Evidence) :
    review check_dd769864939c_44 e = .complete ↔ fulfilled check_dd769864939c_44 e :=
  complete_iff check_dd769864939c_44 e
example : tests check_dd769864939c_44 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《酒泉市锁阳城遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056af625f31e4
原文节选
第二十一条（节选）　出现危及文物和环境安全的情形，瓜州县人民政府文物行政部门应当及时责令停止相关活动。
及时办理
-/
def check_a9636c9b0856_21 : Rule := ⟨.time, "出现危及文物和环境安全的情形，瓜州县人民政府文物行政部门", "及时", "责令停止相关活动"⟩
theorem rule_a9636c9b0856_21 (e : Evidence) :
    review check_a9636c9b0856_21 e = .complete ↔ fulfilled check_a9636c9b0856_21 e :=
  complete_iff check_a9636c9b0856_21 e
example : tests check_a9636c9b0856_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《酒泉市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056ad96c57377
原文节选
第二十二条（节选）　饮用水水源保护区确定后，市人民政府生态环境行政主管部门或者其派出机构应当及时通知同级公安机关，
及时办理
-/
def check_0d34ae0a35ec_22 : Rule := ⟨.time, "饮用水水源保护区确定后，市人民政府生态环境行政主管部门或者其派出机构", "及时", "通知同级公安机关"⟩
theorem rule_0d34ae0a35ec_22 (e : Evidence) :
    review check_0d34ae0a35ec_22 e = .complete ↔ fulfilled check_0d34ae0a35ec_22 e :=
  complete_iff check_0d34ae0a35ec_22 e
example : tests check_0d34ae0a35ec_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《酒泉市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056ad96c57377
原文节选
第三十条（节选）　乡镇人民政府应当定期组织开展饮用水水源巡查检查，
周期办理
-/
def check_0d34ae0a35ec_30 : Rule := ⟨.period, "乡镇人民政府", "定期", "组织开展饮用水水源巡查检查"⟩
theorem rule_0d34ae0a35ec_30 (e : Evidence) :
    review check_0d34ae0a35ec_30 e = .complete ↔ fulfilled check_0d34ae0a35ec_30 e :=
  complete_iff check_0d34ae0a35ec_30 e
example : tests check_0d34ae0a35ec_30 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
